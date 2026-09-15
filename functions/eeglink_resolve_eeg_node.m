function [EEG,subjIndex,subjectname,kind,epochIndex] = eeglink_resolve_eeg_node(node)
%EEGLINK_RESOLVE_EEG_NODE Resolve a scalp EEG tree node to the correct data container.
% Handles the important distinction between Epoch_n under raw EEG and
% Epoch_n under EEG_preprocessed.
global allsubjects alleegs alleegs_preprocessed allepochs allepochs_preprocessed;
EEG=[]; subjIndex=[]; subjectname=''; kind=''; epochIndex=[];
if isempty(node), error('Select an EEG or epoch in the Database tree first.'); end

% Locate subject ancestor robustly.
s=node;
while ~isempty(s)
    nm=char(s.getName);
    if startsWith(nm,'S_'), break; end
    try, s=s.getParent; catch, s=[]; end
end
if isempty(s), error('Could not resolve the subject from the selected tree node.'); end
subjectname=char(s.getName);
if startsWith(subjectname,'S_'), subjectname=subjectname(3:end); end
subjIndex=find(strcmp(allsubjects.names,subjectname),1);
if isempty(subjIndex), error('Could not resolve subject %s.',subjectname); end

nm=char(node.getName);
if strcmp(nm,'EEG')
    EEG=alleegs{subjIndex}; kind='EEG';
elseif strcmp(nm,'EEG_preprocessed') || strcmp(nm,'Preprocessed EEG')
    EEG=alleegs_preprocessed{subjIndex}; kind='EEG_preprocessed';
elseif startsWith(nm,'Preprocessed Epoch_')
    epochIndex=str2double(extractAfter(string(nm),'Preprocessed Epoch_'));
    EEG=allepochs_preprocessed{subjIndex,epochIndex}; kind='Preprocessed Epoch';
elseif startsWith(nm,'Epoch_')
    epochIndex=str2double(extractAfter(string(nm),'Epoch_'));
    parentName='';
    try
        pnode=node.getParent;
        if ~isempty(pnode), parentName=char(pnode.getName); end
    catch
    end
    if strcmp(parentName,'EEG_preprocessed')
        EEG=allepochs_preprocessed{subjIndex,epochIndex};
        kind='Epoch from preprocessed EEG';
    else
        EEG=allepochs{subjIndex,epochIndex};
        kind='Epoch';
    end
else
    error('Selected node is not scalp EEG data.');
end
if isempty(EEG) || ~isstruct(EEG) || ~isfield(EEG,'data') || isempty(EEG.data)
    error('The selected EEG/epoch is empty.');
end
end
