function EEG = eeglink_run_preprocessing(node, tree, S)
% Native EEGLINK preprocessing engine (EEGLAB + ICLabel)
% Includes progress feedback and automatic tree update.

global allsubjects;
global alleegs;
global alleegs_preprocessed;
global allepochs;
global allepochs_preprocessed;
global treeModel;
global fig1;

if exist('pop_eegfiltnew','file')~=2
    error('EEGLAB function pop_eegfiltnew was not found.');
end
if exist('pop_runica','file')~=2
    error('EEGLAB function pop_runica was not found.');
end
if exist('iclabel','file')~=2
    error('ICLabel plugin was not found.');
end

% -------- Resolve input from the EEGLINK tree --------
nodeName = char(node.getName);
inputKind = '';
epochIndex = [];
subjectNode = [];

if strcmp(nodeName,'EEG')
    inputKind = 'continuous';
    subjectNode = node.getParent;

elseif startsWith(nodeName,'Epoch_')
    epochIndex = str2double(extractAfter(string(nodeName),'Epoch_'));
    directParent = node.getParent;
    try
        if strcmp(char(directParent.getName),'EEG_preprocessed')
            inputKind = 'epoch_from_preprocessed';
        else
            inputKind = 'epoch';
        end
    catch
        inputKind = 'epoch';
    end
    subjectNode = directParent;

    % Some legacy trees place epochs below an intermediate parent.
    % Walk upward until we reach the subject node S_*.
    while ~isempty(subjectNode)
        nm = char(subjectNode.getName);
        if startsWith(nm,'S_')
            break;
        end
        subjectNode = subjectNode.getParent;
    end

elseif strcmp(nodeName,'EEG_preprocessed')
    inputKind = 'continuous_preprocessed';
    subjectNode = node.getParent;

elseif startsWith(nodeName,'Preprocessed')
    error('This node is already preprocessed. Select the original EEG or Epoch node.');

else
    error('Preprocessing is available from EEG or Epoch_n nodes. Selected node: %s',nodeName);
end

if isempty(subjectNode)
    error('Could not determine the subject for the selected node.');
end

subjectname = char(subjectNode.getName);
if startsWith(subjectname,'S_')
    subjectname = subjectname(3:end);
end

subjIndex = find(strcmp(allsubjects.names,subjectname),1);
if isempty(subjIndex)
    error('Subject "%s" was not found in the EEGLINK database.',subjectname);
end

switch inputKind
    case 'continuous'
        if numel(alleegs)<subjIndex || isempty(alleegs{subjIndex}) || ...
                ~isstruct(alleegs{subjIndex}) || ~isfield(alleegs{subjIndex},'data')
            error('The EEG dataset for subject "%s" is empty or invalid.',subjectname);
        end
        EEG = alleegs{subjIndex};

    case 'continuous_preprocessed'
        if numel(alleegs_preprocessed)<subjIndex || isempty(alleegs_preprocessed{subjIndex})
            error('The preprocessed EEG dataset for subject "%s" is empty.',subjectname);
        end
        EEG = alleegs_preprocessed{subjIndex};

    case 'epoch_from_preprocessed'
        if isempty(epochIndex) || isnan(epochIndex) || epochIndex<1
            error('Could not determine the epoch number from node "%s".',nodeName);
        end
        if size(allepochs_preprocessed,1)<subjIndex || ...
                size(allepochs_preprocessed,2)<epochIndex || ...
                isempty(allepochs_preprocessed{subjIndex,epochIndex})
            error('Preprocessed-source Epoch %d for subject "%s" is empty or invalid.',epochIndex,subjectname);
        end
        EEG = allepochs_preprocessed{subjIndex,epochIndex};

    case 'epoch'
        if isempty(epochIndex) || isnan(epochIndex) || epochIndex<1
            error('Could not determine the epoch number from node "%s".',nodeName);
        end
        if size(allepochs,1)<subjIndex || size(allepochs,2)<epochIndex || ...
                isempty(allepochs{subjIndex,epochIndex}) || ...
                ~isstruct(allepochs{subjIndex,epochIndex}) || ...
                ~isfield(allepochs{subjIndex,epochIndex},'data')
            error('Epoch %d for subject "%s" is empty or invalid.',epochIndex,subjectname);
        end
        EEG = allepochs{subjIndex,epochIndex};
end

EEG = eeg_checkset(EEG);

% -------- Progress dialog --------
hProg = [];
useUIProg = false;
try
    % Modern progress dialog when possible
    parentFig = ancestor(fig1,'figure');
    if isempty(parentFig) || ~isvalid(parentFig)
        parentFig = uifigure('Visible','off');
    end
    hProg = uiprogressdlg(parentFig, ...
        'Title','EEGLINK preprocessing', ...
        'Message','Preparing EEG...', ...
        'Value',0, ...
        'Cancelable','off');
    useUIProg = true;
catch
    try
        hProg = waitbar(0,'Preparing EEG...','Name','EEGLINK preprocessing');
    catch
        hProg = [];
    end
end

cleanupObj = onCleanup(@()close_progress(hProg));

    function update_progress(v,msg)
        try
            if isempty(hProg), return; end
            if useUIProg
                hProg.Value = v;
                hProg.Message = msg;
            else
                waitbar(v,hProg,msg);
            end
            drawnow;
        catch
        end
    end

update_progress(0.05,'Checking EEG dataset...');

% -------- Filtering --------
update_progress(0.12,'Filtering EEG...');
if S.highpass>0
    EEG = pop_eegfiltnew(EEG,S.highpass,[]);
end
if S.lowpass>0
    EEG = pop_eegfiltnew(EEG,[],S.lowpass);
end
if S.notch
    bw = 2;
    EEG = pop_eegfiltnew(EEG,S.notchFreq-bw/2,S.notchFreq+bw/2,[],1);
end

% -------- Bad-channel detection --------
update_progress(0.28,'Detecting bad channels...');
badIdx = [];
origLocs = EEG.chanlocs;

if S.detectBad && EEG.nbchan>2
    X = double(EEG.data);
    if ndims(X)>2
        X = reshape(X,size(X,1),[]);
    end

    sd = std(X,0,2);
    cc = zeros(EEG.nbchan,1);

    for c = 1:EEG.nbchan
        oth = setdiff(1:EEG.nbchan,c);
        r = corrcoef(X(c,:)',mean(X(oth,:),1)');
        if numel(r)>=4 && isfinite(r(1,2))
            cc(c) = r(1,2);
        else
            cc(c) = 0;
        end
    end

    ms = median(sd,'omitnan');
    ds = mad(sd,1); if ds==0, ds=eps; end

    mc = median(cc,'omitnan');
    dc = mad(cc,1); if dc==0, dc=eps; end

    badIdx = find(abs(sd-ms)>S.badMAD*ds | cc < mc-S.badMAD*dc);
end

% Temporarily remove bad channels before ICA
if ~isempty(badIdx)
    update_progress(0.36,sprintf('Removing %d bad channel(s) before ICA...',numel(badIdx)));
    EEG = pop_select(EEG,'nochannel',badIdx);
end

% -------- Reference --------
update_progress(0.42,'Applying reference...');
if S.averageReference
    EEG = pop_reref(EEG,[]);
end

% -------- ICA --------
removedICs = [];
if S.runICA
    update_progress(0.50,'Running ICA...');
    % R2026a/modern EEGLAB compatibility: do not pass the legacy
    % 'interrupt' flag through pop_runica (older runica builds treat it as
    % an unknown algorithm flag).  Estimate numerical rank after bad-channel
    % removal/reference and use PCA when the data are rank deficient.
    Xica = double(reshape(EEG.data,EEG.nbchan,[]));
    try
        dataRank = rank(Xica');
    catch
        dataRank = EEG.nbchan;
    end
    dataRank = max(1,min(dataRank,EEG.nbchan));
    if dataRank < EEG.nbchan
        EEG = pop_runica(EEG,'icatype','runica','extended',1,'pca',dataRank);
    else
        EEG = pop_runica(EEG,'icatype','runica','extended',1);
    end
    if ~isfield(EEG,'icaweights') || isempty(EEG.icaweights)
        error('ICA did not produce component weights. ICLabel was not run.');
    end

    % -------- ICLabel --------
    update_progress(0.72,'Classifying components with ICLabel...');
    if exist('pop_iclabel','file')==2
        EEG = pop_iclabel(EEG,'default');
    else
        EEG = iclabel(EEG);
    end

    C = EEG.etc.ic_classification.ICLabel.classifications;
    rm = false(size(C,1),1);

    if S.rejectMuscle
        rm = rm | C(:,2)>=S.muscleThreshold;
    end
    if S.rejectEye
        rm = rm | C(:,3)>=S.eyeThreshold;
    end
    if S.rejectHeart
        rm = rm | C(:,4)>=S.heartThreshold;
    end
    if S.rejectLine
        rm = rm | C(:,5)>=S.lineThreshold;
    end
    if S.rejectChannel
        rm = rm | C(:,6)>=S.channelThreshold;
    end

    removedICs = find(rm);

    if ~isempty(removedICs)
        update_progress(0.82,sprintf('Removing %d artifact component(s)...',numel(removedICs)));
        EEG = pop_subcomp(EEG,removedICs,0);
    end
end

% -------- Interpolation --------
if S.interpolate && ~isempty(badIdx)
    update_progress(0.90,'Interpolating bad channels...');
    EEG = pop_interp(EEG,origLocs,'spherical');

    if S.averageReference
        EEG = pop_reref(EEG,[]);
    end
end

EEG = eeg_checkset(EEG);

% -------- Store provenance --------
EEG.etc.eeglink_preprocessing.settings = S;
EEG.etc.eeglink_preprocessing.bad_channels = badIdx;
EEG.etc.eeglink_preprocessing.removed_ICs = removedICs;

% -------- Store result in EEGLINK --------
update_progress(0.95,'Updating EEGLINK database...');

outputNodeName = '';

if strcmp(inputKind,'epoch')
    % Store preprocessed epoch in its dedicated EEGLINK container.
    if isempty(allepochs_preprocessed)
        allepochs_preprocessed = cell(size(allepochs));
    end
    if size(allepochs_preprocessed,1)<subjIndex || size(allepochs_preprocessed,2)<epochIndex
        allepochs_preprocessed{subjIndex,epochIndex} = [];
    end
    allepochs_preprocessed{subjIndex,epochIndex} = EEG;

    % Keep naming compatible with the legacy code paths that test
    % startsWith(nodeName,'Preprocessed').
    outputNodeName = sprintf('Preprocessed Epoch_%d',epochIndex);
    parentForOutput = node;

else
    if isempty(alleegs_preprocessed)
        alleegs_preprocessed = cell(size(alleegs));
    end
    if numel(alleegs_preprocessed)<subjIndex
        alleegs_preprocessed{subjIndex} = [];
    end
    alleegs_preprocessed{subjIndex} = EEG;

    outputNodeName = 'EEG_preprocessed';
    parentForOutput = node.getParent;
end

% -------- Add/update tree node --------
try
    existing = [];

    for kk = 0:(parentForOutput.getChildCount-1)
        ch = parentForOutput.getChildAt(kk);
        if strcmp(char(ch.getName),outputNodeName)
            existing = ch;
            break;
        end
    end

    if isempty(existing)
        outNode = eeglink_legacy_treenode('dummy',outputNodeName,[],0);
        treeModel.insertNodeInto(outNode,parentForOutput,parentForOutput.getChildCount());
        existing = outNode;
    end

    % Selection expands ancestors and reveals the new node.
    try
        tree.setSelectedNode(existing);
        try, tree.JShim.fireClicked(existing); catch, end
    catch MEsel
        warning('EEGLINK:TreeSelect','Could not select the preprocessed node: %s',MEsel.message);
    end

    drawnow;

catch ME_tree
    warning('EEGLINK:TreeUpdate', ...
        'Preprocessing succeeded but the tree could not be refreshed: %s',ME_tree.message);
end

update_progress(1.0,'Preprocessing completed.');
pause(0.2);

% -------- Optional disk save --------
choice = questdlg( ...
    'Preprocessing completed. Save a copy as an EEGLAB .set file?', ...
    'EEGLINK','Save .set','Not now','Not now');

if strcmp(choice,'Save .set')
    [file,path] = uiputfile('*.set','Save preprocessed EEG as');

    if ~isequal(file,0)
        EEG.setname = erase(file,'.set');
        EEG = pop_saveset(EEG,'filename',file,'filepath',path);
        % Preserve the same EEGLINK container after saving.  Previously an
        % epoch-level save incorrectly overwrote alleegs_preprocessed.
        if strcmp(inputKind,'epoch')
            allepochs_preprocessed{subjIndex,epochIndex} = EEG;
        else
            alleegs_preprocessed{subjIndex} = EEG;
        end
    end
end

if strcmp(inputKind,'epoch')
    resultLabel = sprintf('Preprocessed Epoch_%d',epochIndex);
else
    resultLabel = 'EEG_preprocessed';
end

try, eeglink_focus_main(); catch, end
msgbox(sprintf([ ...
    'Preprocessing completed for %s.\n\n' ...
    'Bad channels detected: %d\n' ...
    'ICs removed: %d\n\n' ...
    'The cleaned dataset is now available as %s.'], ...
    subjectname,numel(badIdx),numel(removedICs),resultLabel), ...
    'EEGLINK');

end

function close_progress(h)
try
    if isempty(h), return; end
    if isvalid(h)
        close(h);
    else
        delete(h);
    end
catch
    try delete(h); catch, end
end
end
