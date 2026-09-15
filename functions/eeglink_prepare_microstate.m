function [ok,msg,toolboxRoot]=eeglink_prepare_microstate(interactive)
%EEGLINK_PREPARE_MICROSTATE Locate/activate the legacy Microstate EEGLAB toolbox.
% Pass 25.3 stores it persistently under EEGLINK/external when installed once.
if nargin<1, interactive=true; end
ok=false; msg=''; toolboxRoot='';
required={'pop_micro_selectdata','pop_micro_segment'};
rootDir=getappdata(0,'EEGLINK_ROOT');
if isempty(rootDir), rootDir=fileparts(fileparts(mfilename('fullpath'))); end
extDir=fullfile(rootDir,'external');
bundledRoot=fullfile(extDir,'Microstate-EEGlab-toolbox');

% 1) Prefer the toolbox stored once inside EEGLINK/external.
candidates={fullfile(bundledRoot,'MST1.0'), bundledRoot};
for k=1:numel(candidates)
    if isfolder(candidates{k})
        addpath(genpath(candidates{k})); rehash;
        if local_ok(required)
            toolboxRoot=candidates{k}; ok=true; return
        end
    end
end

% 2) Already available elsewhere.
if local_ok(required)
    toolboxRoot=fileparts(which(required{1})); ok=true; return
end

% 3) Saved legacy location.
try
    if ispref('EEGLINK','MicrostateToolboxPath')
        p=getpref('EEGLINK','MicrostateToolboxPath');
        if isfolder(p)
            addpath(genpath(p)); rehash;
            if local_ok(required), toolboxRoot=p; ok=true; return; end
        end
    end
catch
end

msg=['Dynamic microstate analysis requires the legacy Microstate EEGLAB toolbox ' ...
     '(Poulsen et al.; pop_micro_selectdata.m and pop_micro_segment.m).'];
if ~interactive, return; end

choice=questdlg({msg, ...
    'EEGLINK can install it once inside external/Microstate-EEGlab-toolbox, or you can select an existing folder.'}, ...
    'EEGLINK - Microstate toolbox','Install once in external','Select existing folder','Cancel','Install once in external');

if strcmp(choice,'Install once in external')
    try
        if ~isfolder(extDir), mkdir(extDir); end
        zipFile=fullfile(extDir,'Microstate-EEGlab-toolbox.zip');
        url='https://github.com/atpoulsen/Microstate-EEGlab-toolbox/archive/refs/heads/master.zip';
        websave(zipFile,url);
        tmp=fullfile(extDir,'_microstate_unpack');
        if isfolder(tmp), rmdir(tmp,'s'); end
        mkdir(tmp); unzip(zipFile,tmp); delete(zipFile);
        d=dir(fullfile(tmp,'Microstate-EEGlab-toolbox-*'));
        d=d([d.isdir]);
        if isempty(d), error('Downloaded archive structure was not recognized.'); end
        src=fullfile(d(1).folder,d(1).name);
        if isfolder(bundledRoot), rmdir(bundledRoot,'s'); end
        movefile(src,bundledRoot);
        rmdir(tmp,'s');
        p=fullfile(bundledRoot,'MST1.0');
        if ~isfolder(p), p=bundledRoot; end
        addpath(genpath(p)); rehash;
        toolboxRoot=p;
    catch ME
        msg=['Automatic Microstate toolbox installation failed: ' ME.message];
    end
elseif strcmp(choice,'Select existing folder')
    p=uigetdir(pwd,'Select the Microstate EEGLAB toolbox folder');
    if ~isequal(p,0)
        addpath(genpath(p)); rehash;
        if local_ok(required)
            toolboxRoot=p;
            try, setpref('EEGLINK','MicrostateToolboxPath',p); catch, end
        end
    end
end

ok=local_ok(required);
if ok, msg='';
elseif ~contains(msg,'failed')
    msg=['Microstate toolbox is still unavailable. Required: pop_micro_selectdata.m and pop_micro_segment.m.'];
end
end

function tf=local_ok(required)
tf=all(cellfun(@(f)exist(f,'file')==2,required));
end
