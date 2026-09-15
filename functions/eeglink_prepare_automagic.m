function automagicDir = eeglink_prepare_automagic()
%EEGLINK_PREPARE_AUTOMAGIC Prepare the bundled Automagic dependency.
% EEGLINK historically calls Automagic classes/functions directly. Modern
% Automagic ships its own addAutomagicPaths.m helper, so use that rather
% than recursively adding the whole toolbox (which can create EEGLAB path
% conflicts).

rootDir = getappdata(0,'EEGLINK_ROOT');
if isempty(rootDir) || ~isfolder(rootDir)
    rootDir = fileparts(fileparts(mfilename('fullpath')));
end

automagicDir = fullfile(rootDir,'external','automagic-master');
if ~isfolder(automagicDir)
    error('EEGLINK:AutomagicMissing', ...
        ['Automagic is required for EEGLINK preprocessing but was not found.\n\n' ...
         'Download Automagic and unzip it so this folder exists:\n%s\n\n' ...
         'The folder should contain addAutomagicPaths.m, src/, preprocessing/, and gui/.'], ...
         automagicDir);
end

% Put only the Automagic root on the path first, then let Automagic manage
% its own required paths. This mirrors Automagic''s supported startup model.
addpath(automagicDir);
rehash;

if exist('addAutomagicPaths','file') == 2
    oldDir = pwd;
    c = onCleanup(@()cd(oldDir));
    try
        cd(automagicDir);
        addAutomagicPaths();
    catch ME
        clear c
        error('EEGLINK:AutomagicSetupFailed', ...
            'Automagic was found, but its path setup failed: %s', ME.message);
    end
    clear c
else
    % Fallback for older Automagic versions used by legacy EEGLINK.
    legacyDirs = {'src','preprocessing','gui','eeglab_plugin'};
    for k = 1:numel(legacyDirs)
        p = fullfile(automagicDir,legacyDirs{k});
        if isfolder(p), addpath(genpath(p)); end
    end
end

rehash;
if exist('ConstantGlobalValues','class') ~= 8 && exist('ConstantGlobalValues','file') ~= 2
    error('EEGLINK:AutomagicIncomplete', ...
        ['Automagic is present at:\n%s\n\n' ...
         'but ConstantGlobalValues.m could not be found after initialization. ' ...
         'Please use a complete Automagic distribution.'], automagicDir);
end
end
