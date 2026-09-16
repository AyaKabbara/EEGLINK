function eeglink_scalp_microstates(node)
%EEGLINK_SCALP_MICROSTATES Run scalp EEG microstate analysis with MICROSTATELAB.
% Scalp microstates are distinct from EEGLINK Brain Network States (BNS).
global tree allsubjects alleegs alleegs_preprocessed allepochs allepochs_preprocessed;
if nargin<1 || isempty(node), try, node=tree.getSelectedNode; catch, node=[]; end, end
if isempty(node), errordlg('Select EEG, EEG_preprocessed, or an Epoch first.','EEGLINK - Scalp Microstates'); return; end
try
    [EEG,label]=local_get_eeg(node,allsubjects,alleegs,alleegs_preprocessed,allepochs,allepochs_preprocessed);
catch ME, errordlg(ME.message,'EEGLINK - Scalp Microstates'); return; end
if isempty(EEG)||~isstruct(EEG)||~isfield(EEG,'data')||isempty(EEG.data), errordlg('Selected item does not contain EEG data.','EEGLINK - Scalp Microstates'); return; end
if ~isfield(EEG,'chanlocs')||isempty(EEG.chanlocs), errordlg('Channel locations are required.','EEGLINK - Scalp Microstates'); return; end
[ok,msg]=eeglink_prepare_eeglab(true); if ~ok, errordlg(msg,'EEGLINK - EEGLAB'); return; end
[ok,msg]=eeglink_prepare_microstatelab(true); if ~ok, errordlg(msg,'EEGLINK - MICROSTATELAB'); return; end

% Ensure the fields expected by EEGLAB/MICROSTATELAB exist.
try, EEG=eeg_checkset(EEG); catch, end
if ~isfield(EEG,'setname')||isempty(EEG.setname), EEG.setname=['EEGLINK_' regexprep(label,'[^A-Za-z0-9_]','_')]; end
if ndims(EEG.data)<3, EEG.trials=1; EEG.pnts=size(EEG.data,2); else, EEG.trials=size(EEG.data,3); EEG.pnts=size(EEG.data,2); end

T=eeglink_theme();
f=figure('Name','EEGLINK - Scalp Microstates (MICROSTATELAB)','NumberTitle','off','MenuBar','none','ToolBar','none','Color',T.Bg,'Units','pixels','Position',[420 190 650 520],'Resize','off','WindowStyle','normal'); movegui(f,'center');
card=uipanel(f,'Units','normalized','Position',[.055 .06 .89 .88],'BackgroundColor',T.Card,'BorderType','line','HighlightColor',T.Border);
uicontrol(card,'Style','text','Units','normalized','Position',[.06 .84 .88 .09],'String','Scalp EEG Microstates — MICROSTATELAB','HorizontalAlignment','left','FontName',T.FontName,'FontSize',T.FontTitle,'FontWeight','bold','ForegroundColor',T.Navy,'BackgroundColor',T.Card);
uicontrol(card,'Style','text','Units','normalized','Position',[.06 .755 .88 .08],'String',['Selected data: ' label newline 'Individual microstate maps are identified using MICROSTATELAB; GFP-peak selection is handled by the toolbox.'],'HorizontalAlignment','left','FontName',T.FontName,'FontSize',9.5,'ForegroundColor',T.Muted,'BackgroundColor',T.Card);
mklabel('Minimum number of classes',.62); hMin=mkedit('4',.62);
mklabel('Maximum number of classes',.53); hMax=mkedit('7',.53);
mklabel('K-means restarts',.44); hRep=mkedit('20',.44);
mklabel('Maximum maps (Inf = all eligible peaks)',.35); hMaps=mkedit('Inf',.35);
hGFP=uicontrol(card,'Style','checkbox','Units','normalized','Position',[.07 .255 .38 .055],'String','Use GFP peaks','Value',1,'FontName',T.FontName,'BackgroundColor',T.Card,'ForegroundColor',T.Text);
hPol=uicontrol(card,'Style','checkbox','Units','normalized','Position',[.52 .255 .38 .055],'String','Ignore polarity','Value',1,'FontName',T.FontName,'BackgroundColor',T.Card,'ForegroundColor',T.Text);
hNorm=uicontrol(card,'Style','checkbox','Units','normalized','Position',[.07 .19 .38 .055],'String','Normalize maps for clustering','Value',1,'FontName',T.FontName,'BackgroundColor',T.Card,'ForegroundColor',T.Text);
uicontrol(card,'Style','pushbutton','Units','normalized','Position',[.49 .07 .20 .075],'String','Run','FontName',T.FontName,'FontWeight','bold','BackgroundColor',T.Navy,'ForegroundColor',[1 1 1],'Callback',@runAnalysis);
uicontrol(card,'Style','pushbutton','Units','normalized','Position',[.72 .07 .18 .075],'String','Cancel','FontName',T.FontName,'Callback',@(s,e)delete(f));

    function mklabel(txt,y), uicontrol(card,'Style','text','Units','normalized','Position',[.07 y .40 .05],'String',txt,'HorizontalAlignment','left','FontName',T.FontName,'ForegroundColor',T.Text,'BackgroundColor',T.Card); end
    function h=mkedit(txt,y), h=uicontrol(card,'Style','edit','Units','normalized','Position',[.52 y .38 .055],'String',txt,'FontName',T.FontName,'BackgroundColor',[1 1 1]); end
    function runAnalysis(~,~)
        mn=str2double(get(hMin,'String')); mx=str2double(get(hMax,'String')); rp=str2double(get(hRep,'String')); mm=str2double(get(hMaps,'String'));
        if ~(isfinite(mn)&&isfinite(mx)&&isfinite(rp)&&(isfinite(mm)||isinf(mm))) || mn<2 || mx<mn || rp<1 || mm<=0
            errordlg('Please enter valid MICROSTATELAB parameters.','EEGLINK - Scalp Microstates'); return; end
        cp=struct('MinClasses',round(mn),'MaxClasses',round(mx),'MaxMaps',mm,'Restarts',round(rp), ...
            'GFPPeaks',logical(get(hGFP,'Value')),'IgnorePolarity',logical(get(hPol,'Value')),'UseAAHC',false,'Normalize',logical(get(hNorm,'Value')));
        try
            w=waitbar(.1,'MICROSTATELAB: identifying individual microstate maps...','Name','EEGLINK - Scalp Microstates'); c=onCleanup(@()local_close_waitbar(w)); %#ok<NASGU>
            % Explicit SelectedSets and complete ClustPar avoid invoking the native parameter GUI.
            [Eout,~,~]=pop_FindMSMaps(EEG,1,'ClustPar',cp);
            if isempty(Eout)||~isfield(Eout,'msinfo'), error('MICROSTATELAB did not return microstate-map information.'); end
            waitbar(.85,w,'Storing and displaying MICROSTATELAB results...'); drawnow;
            setappdata(0,'EEGLINK_LAST_SCALP_MICROSTATES',Eout);
            setappdata(0,'EEGLINK_LAST_SCALP_MICROSTATES_ENGINE','MICROSTATELAB');
            local_close_waitbar(w); local_plot_results(Eout,label,T,round(mn),round(mx));
        catch ME
            errordlg(sprintf('MICROSTATELAB analysis could not be completed:\n%s\n\nFunction: %s, line %d',ME.message,ME.stack(1).name,ME.stack(1).line),'EEGLINK - Scalp Microstates');
        end
    end
end

function [EEG,label]=local_get_eeg(node,allsubjects,alleegs,alleegs_preprocessed,allepochs,allepochs_preprocessed)
name=char(node.getName); label=name; EEG=[]; p=node; subj='';
while ~isempty(p), nm=char(p.getName); if startsWith(nm,'S_'), subj=nm(3:end); break; end, try,p=p.getParent;catch,p=[];end, end
if isempty(subj), error('Select channel-level EEG data belonging to a subject.'); end
idx=find(strcmp(allsubjects.names,subj),1); if isempty(idx), error('Selected subject could not be resolved.'); end
if strcmp(name,'EEG'), EEG=alleegs{idx}; label=[subj ' / EEG']; return; end
if strcmp(name,'EEG_preprocessed'), EEG=alleegs_preprocessed{idx}; label=[subj ' / EEG_preprocessed']; return; end
if startsWith(name,'Epoch_')
 n=str2double(extractAfter(string(name),'Epoch_')); if ~isfinite(n), error('Selected epoch could not be resolved.'); end
 try,parentName=char(node.getParent.getName);catch,parentName='';end
 if strcmp(parentName,'EEG_preprocessed'), EEG=allepochs_preprocessed{idx,n}; else, EEG=allepochs{idx,n}; end
 label=sprintf('%s / %s',subj,name); return
end
error('Scalp microstates can be computed from EEG, EEG_preprocessed, or Epoch nodes.');
end

function local_plot_results(E,label,T,mn,mx)
% MICROSTATELAB stores solutions in E.msinfo.MSMaps(K).Maps (maps x channels).
ks=[]; for k=mn:mx, try, if ~isempty(E.msinfo.MSMaps(k).Maps), ks(end+1)=k; end, catch, end, end %#ok<AGROW>
if isempty(ks), error('No MICROSTATELAB clustering solution was returned.'); end
K=ks(1); if ismember(4,ks), K=4; end
P=double(E.msinfo.MSMaps(K).Maps); if size(P,2)==numel(E.chanlocs), P=P'; end
f=figure('Name',['EEGLINK - MICROSTATELAB - ' label],'NumberTitle','off','Color',T.Bg,'MenuBar','none'); tiledlayout(f,ceil(K/2),2,'TileSpacing','compact','Padding','compact');
for k=1:K, ax=nexttile; axes(ax); topoplot(P(:,k),E.chanlocs,'electrodes','on','style','both'); title(sprintf('Microstate %s',char('A'+k-1)),'FontName',T.FontName,'Color',T.Navy); end
sgtitle(sprintf('MICROSTATELAB individual microstate maps — %d-class solution',K),'FontName',T.FontName,'FontWeight','bold','Color',T.Navy);
end
function local_close_waitbar(w), try,if ~isempty(w)&&isgraphics(w),close(w);end,catch,end, end
