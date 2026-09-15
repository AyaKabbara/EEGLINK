function [ok,msg,bctDir]=eeglink_prepare_bct(interactive)
%EEGLINK_PREPARE_BCT Locate/add BCT. Pass 25.3 stores it under external/BCT.
if nargin<1, interactive=true; end
required={'strengths_und','degrees_und','clustering_coef_wu','betweenness_wei', ...
          'community_louvain','participation_coef','module_degree_zscore','agreement','consensus_und'};
rootDir=getappdata(0,'EEGLINK_ROOT');
if isempty(rootDir), rootDir=fileparts(fileparts(mfilename('fullpath'))); end
extDir=fullfile(rootDir,'external'); bctDir=fullfile(extDir,'BCT');

if isfolder(bctDir), addpath(genpath(bctDir)); rehash; end
if local_ok(required), ok=true; msg='Brain Connectivity Toolbox is available.'; return; end

try
    if ispref('EEGLINK','BCTPath')
        p=getpref('EEGLINK','BCTPath');
        if isfolder(p), addpath(genpath(p)); rehash; end
        if local_ok(required), bctDir=p; ok=true; msg='Brain Connectivity Toolbox is available.'; return; end
    end
catch
end

ok=false; msg='Brain Connectivity Toolbox is unavailable.';
if ~interactive, return; end
choice=questdlg(['BCT is used for group graph metrics and connector/provincial hubs. ' ...
    'EEGLINK can install it once inside external/BCT, or you can select an existing BCT folder.'], ...
    'EEGLINK - BCT','Install once in external','Select existing folder','Cancel','Install once in external');
if strcmp(choice,'Install once in external')
    try
        if ~isfolder(extDir), mkdir(extDir); end
        z=fullfile(extDir,'BCT.zip');
        websave(z,'https://github.com/brainlife/BCT/archive/refs/heads/master.zip');
        tmp=fullfile(extDir,'_bct_unpack'); if isfolder(tmp), rmdir(tmp,'s'); end; mkdir(tmp);
        unzip(z,tmp); delete(z);
        d=dir(fullfile(tmp,'BCT-*')); d=d([d.isdir]);
        if isempty(d), error('Downloaded BCT archive structure was not recognized.'); end
        src=fullfile(d(1).folder,d(1).name);
        % brainlife/BCT contains the actual MATLAB functions in BCT/.
        inner=fullfile(src,'BCT'); if isfolder(inner), src=inner; end
        if isfolder(bctDir), rmdir(bctDir,'s'); end
        copyfile(src,bctDir); rmdir(tmp,'s');
        addpath(genpath(bctDir)); rehash;
    catch ME
        msg=['Automatic BCT installation failed: ' ME.message];
    end
elseif strcmp(choice,'Select existing folder')
    p=uigetdir(pwd,'Select Brain Connectivity Toolbox folder');
    if ~isequal(p,0)
        addpath(genpath(p)); rehash;
        if local_ok(required), bctDir=p; try, setpref('EEGLINK','BCTPath',p); catch, end, end
    end
end
ok=local_ok(required);
if ok, msg='Brain Connectivity Toolbox is available.';
elseif ~contains(msg,'failed')
    missing=required(cellfun(@(f)isempty(which(f)),required));
    msg=['Missing BCT function(s): ' strjoin(missing,', ') '.'];
end
end
function tf=local_ok(required)
tf=all(cellfun(@(f)~isempty(which(f)),required));
end
