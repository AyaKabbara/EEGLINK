function [ok,msg,nbsDir]=eeglink_prepare_nbs(interactive)
%EEGLINK_PREPARE_NBS Locate NBS v1.2. Prefer EEGLINK/external/NBS1.2.
% If it is absent, EEGLINK can download the small official NITRC archive.
if nargin<1, interactive=true; end
rootDir=getappdata(0,'EEGLINK_ROOT');
if isempty(rootDir), rootDir=fileparts(fileparts(mfilename('fullpath'))); end
nbsDir=fullfile(rootDir,'external','NBS1.2');
if local_valid(nbsDir)
    addpath(genpath(nbsDir)); local_temp(nbsDir); ok=true; msg='Bundled NBS v1.2 is available.'; return
end
% Saved external path (legacy fallback)
try
    if ispref('EEGLINK','NBSPath')
        q=getpref('EEGLINK','NBSPath');
        if local_valid(q), nbsDir=q; addpath(genpath(q)); local_temp(q); ok=true; msg='NBS v1.2 is available.'; return; end
    end
catch
end
ok=false; msg='NBS v1.2 was not found.';
if ~interactive, return; end
choice=questdlg(['Edge-wise group analysis uses NBS v1.2. EEGLINK can install the official small NBS archive into external/NBS1.2, ' ...
    'or you can select an existing NBS1.2 folder.'], ...
    'EEGLINK - NBS','Install automatically','Select existing folder','Cancel','Install automatically');
if strcmp(choice,'Install automatically')
    try
        extDir=fullfile(rootDir,'external'); if ~isfolder(extDir), mkdir(extDir); end
        z=fullfile(extDir,'NBS1.2.zip');
        url='https://www.nitrc.org/frs/download.php/5064/NBS1.2.zip';
        websave(z,url);
        tmp=fullfile(extDir,'_nbs_unpack'); if isfolder(tmp), rmdir(tmp,'s'); end; mkdir(tmp);
        unzip(z,tmp); delete(z);
        candidates=dir(fullfile(tmp,'**','NBSrun.m'));
        src='';
        for k=1:numel(candidates)
            c=candidates(k).folder;
            if isfile(fullfile(c,'NBSrun.m')), src=c; break; end
        end
        if isempty(src), error('The downloaded archive did not contain NBSrun.m.'); end
        if isfolder(nbsDir), rmdir(nbsDir,'s'); end
        copyfile(src,nbsDir); rmdir(tmp,'s');
    catch ME
        msg=['Automatic NBS install failed: ' ME.message];
    end
elseif strcmp(choice,'Select existing folder')
    q=uigetdir(pwd,'Select NBS1.2 folder (contains NBSrun.m)');
    if ~isequal(q,0) && local_valid(q)
        nbsDir=q; try, setpref('EEGLINK','NBSPath',q); catch, end
    end
end
if local_valid(nbsDir)
    addpath(genpath(nbsDir)); local_temp(nbsDir); ok=true; msg='NBS v1.2 is available.';
else
    if ~contains(msg,'failed'), msg='NBSrun.m was not found. Edge-wise group analysis cannot run until NBS is available.'; end
end
end

function tf=local_valid(p)
tf=isfolder(p) && isfile(fullfile(p,'NBSrun.m'));
end
function local_temp(p)
t=fullfile(p,'temp'); if ~isfolder(t), mkdir(t); end
end
