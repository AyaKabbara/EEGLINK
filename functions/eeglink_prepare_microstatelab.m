function [ok,msg,toolboxRoot]=eeglink_prepare_microstatelab(interactive)
%EEGLINK_PREPARE_MICROSTATELAB Locate/activate MICROSTATELAB.
% Official project: ThomasKoenigBern/microstates (EEGLAB plugin).
if nargin<1, interactive=true; end
ok=false; msg=''; toolboxRoot='';
required={'eegplugin_microstatelab','pop_FindMSMaps'};
rootDir=getappdata(0,'EEGLINK_ROOT');
if isempty(rootDir), rootDir=fileparts(fileparts(mfilename('fullpath'))); end
extDir=fullfile(rootDir,'external');
bundledRoot=fullfile(extDir,'MICROSTATELAB');

candidates={bundledRoot};
try
    if ispref('EEGLINK','MicrostateLabPath'), candidates{end+1}=getpref('EEGLINK','MicrostateLabPath'); end
catch
end
for k=1:numel(candidates)
    p=candidates{k};
    if isfolder(p)
        addpath(genpath(p)); rehash;
        if local_ok(required), toolboxRoot=p; ok=true; local_init(); return; end
    end
end
if local_ok(required)
    toolboxRoot=fileparts(which('eegplugin_microstatelab')); ok=true; local_init(); return
end

msg=['Scalp Microstates require MICROSTATELAB (Koenig and colleagues), the EEGLAB plugin for standardized resting-state EEG microstate analysis.'];
if ~interactive, return; end
choice=questdlg({msg,'EEGLINK can install the official GitHub repository once inside external/MICROSTATELAB, or use an existing installation.'}, ...
    'EEGLINK - MICROSTATELAB','Install official toolbox','Select existing folder','Cancel','Install official toolbox');
if strcmp(choice,'Install official toolbox')
    try
        if ~isfolder(extDir), mkdir(extDir); end
        zipFile=fullfile(extDir,'MICROSTATELAB.zip');
        url='https://github.com/ThomasKoenigBern/microstates/archive/refs/heads/main.zip';
        websave(zipFile,url);
        tmp=fullfile(extDir,'_microstatelab_unpack');
        if isfolder(tmp), rmdir(tmp,'s'); end
        mkdir(tmp); unzip(zipFile,tmp); delete(zipFile);
        d=dir(fullfile(tmp,'microstates-*')); d=d([d.isdir]);
        if isempty(d), error('Downloaded MICROSTATELAB archive structure was not recognized.'); end
        src=fullfile(d(1).folder,d(1).name);
        if isfolder(bundledRoot), rmdir(bundledRoot,'s'); end
        movefile(src,bundledRoot); rmdir(tmp,'s');
        addpath(genpath(bundledRoot)); rehash; toolboxRoot=bundledRoot;
        try, setpref('EEGLINK','MicrostateLabPath',bundledRoot); catch, end
    catch ME
        msg=['Automatic MICROSTATELAB installation failed: ' ME.message];
    end
elseif strcmp(choice,'Select existing folder')
    p=uigetdir(pwd,'Select the MICROSTATELAB folder (contains eegplugin_microstatelab.m)');
    if ~isequal(p,0)
        addpath(genpath(p)); rehash;
        if local_ok(required)
            toolboxRoot=p;
            try, setpref('EEGLINK','MicrostateLabPath',p); catch, end
        end
    end
end
ok=local_ok(required);
if ok, msg=''; local_init();
elseif ~contains(msg,'failed'), msg='MICROSTATELAB is unavailable. Required: eegplugin_microstatelab.m and pop_FindMSMaps.m.'; end
end

function tf=local_ok(required)
tf=all(cellfun(@(f)exist(f,'file')==2,required));
end
function local_init()
try, eegplugin_microstatelab; catch, end
end
