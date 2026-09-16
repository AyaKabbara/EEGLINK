function rootDir = eeglink_setup(varargin)
%EEGLINK_SETUP Initialize EEGLINK paths and core dependencies.
%   ROOTDIR = EEGLINK_SETUP() adds the EEGLINK code folders to the MATLAB
%   path and changes the working directory to the EEGLINK root.
%
%   Current core workflow dependencies:
%       - EEGLAB
%       - firfilt plugin (pop_eegfiltnew)
%       - ICLabel
%
%   Optional legacy modules are intentionally not required at startup.

rootDir = fileparts(mfilename('fullpath'));


% Remove paths belonging to older EEGLINK copies. This prevents MATLAB
% callbacks from mixing Pass 24.x files with Pass 22/23 resources.
try
    pp = strsplit(path,pathsep);
    for ii = 1:numel(pp)
        q = pp{ii};
        if isempty(q) || strcmpi(q,rootDir), continue; end
        [parentq,leafq] = fileparts(q);
        isOldRoot = isfile(fullfile(q,'eegLink.m'));
        isOldChild = isfile(fullfile(parentq,'eegLink.m')) && ...
            (strcmpi(leafq,'forms') || strcmpi(leafq,'functions'));
        if isOldRoot || isOldChild
            try, rmpath(q); catch, end
        end
    end
catch
end


% R2026a hot-swap protection: MATLAB caches class definitions by their old
% absolute file location. When switching between EEGLINK Pass folders in the
% same MATLAB session, EEGLinkTreeNode can therefore remain bound to a deleted
% or removed older folder even after rmpath(). Clear class definitions once
% before the tree classes are instantiated.
try
    loadedFiles = inmem('-completenames');
    staleEEGLinkClass = false;
    classNames = {'EEGLinkTreeNode.m','EEGLinkTree.m','EEGLinkTreeModel.m', ...
                  'EEGLinkJTreeShim.m','EEGLinkTreePath.m','EEGLinkTreeEvent.m'};
    for jj = 1:numel(loadedFiles)
        f = loadedFiles{jj};
        if isempty(f), continue; end
        [~,nm,ex] = fileparts(f);
        if any(strcmpi([nm ex],classNames)) && ~startsWith(lower(f),lower(rootDir))
            staleEEGLinkClass = true;
            break;
        end
    end
    if staleEEGLinkClass
        evalin('base','clear classes');
        rehash;
    end
catch
    % If MATLAB refuses to clear classes because the user still has a live
    % object from another app, startup can continue and the message below
    % will explain the one-line manual reset if needed.
end


% Core EEGLINK code folders
addpath(rootDir);

formsDir = fullfile(rootDir,'forms');
functionsDir = fullfile(rootDir,'functions');

if isfolder(formsDir)
    addpath(formsDir);
end

if isfolder(functionsDir)
    addpath(genpath(functionsDir));
end

% Add optional small toolboxes only when they are actually populated.
% Large dependencies (EEGLAB/FieldTrip/BrainNet Viewer) remain external.
optionalDirs = { ...
    fullfile(rootDir,'external','BCT'), ...
    fullfile(rootDir,'external','NBS1.2'), ...
    fullfile(rootDir,'external','Microstate-EEGlab-toolbox','MST1.0'), ...
    fullfile(rootDir,'external','MICROSTATELAB')};
for kk=1:numel(optionalDirs)
    q=optionalDirs{kk};
    if isfolder(q)
        try
            names={dir(q).name};
            hasMFiles=any(endsWith(names,'.m','IgnoreCase',true));
            if ~hasMFiles
                dd=dir(fullfile(q,'**','*.m')); hasMFiles=~isempty(dd);
            end
            if hasMFiles, addpath(genpath(q)); end
        catch
        end
    end
end

% Preserve compatibility with legacy relative resources.
if ~strcmp(pwd,rootDir)
    cd(rootDir);
end

% Make root available to callbacks/helpers.
setappdata(0,'EEGLINK_ROOT',rootDir);

% Check only the dependencies used by the current Load + Preprocess workflow.
try
    eeglink_check_core_dependencies(false);
catch
    % Dependency checking must never block GUI startup.
end

% Verify bundled EEGLINK data resources.
try
    atlasFile = fullfile(rootDir,'data','Inverse','scout_Desikan-Killiany_68.mat');
    if ~isfile(atlasFile)
        warning('EEGLINK:MissingData', ...
            'EEGLINK inverse data is incomplete. Missing: %s',atlasFile);
    end
catch
end

end
