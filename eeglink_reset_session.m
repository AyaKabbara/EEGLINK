function eeglink_reset_session()
%EEGLINK_RESET_SESSION Clear stale EEGLINK path/class state between Pass folders.
rootDir=fileparts(mfilename('fullpath'));

% Remove every other EEGLINK root/forms/functions directory from the path.
pp=strsplit(path,pathsep);
for ii=1:numel(pp)
    q=pp{ii};
    if isempty(q), continue; end
    [parentq,leafq]=fileparts(q);
    isRoot=isfile(fullfile(q,'eegLink.m'));
    isChild=isfile(fullfile(parentq,'eegLink.m')) && any(strcmpi(leafq,{'forms','functions'}));
    if (isRoot || isChild) && ~startsWith(lower(q),lower(rootDir))
        try, rmpath(q); catch, end
    end
end

% MATLAB caches class definitions by absolute path.
evalin('base','clear classes');
rehash;
rehash toolboxcache;

addpath(rootDir);
addpath(fullfile(rootDir,'forms'));
addpath(genpath(fullfile(rootDir,'functions')));
cd(rootDir);
setappdata(0,'EEGLINK_ROOT',rootDir);

fprintf('EEGLINK session reset to:\n  %s\n',rootDir);
fprintf('EEGLinkTreeNode now resolves to:\n  %s\n',which('EEGLinkTreeNode'));
end
