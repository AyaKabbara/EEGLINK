function p = eeglink_data_path(relpath)
%EEGLINK_DATA_PATH Return an absolute path inside EEGLINK/data.
% Avoids callbacks accidentally loading resources from an older EEGLINK
% copy that happens to remain on the MATLAB path.
if nargin < 1, relpath = ''; end
rootDir = [];
try, rootDir = getappdata(0,'EEGLINK_ROOT'); catch, end
if isempty(rootDir) || ~isfolder(rootDir)
    rootDir = fileparts(fileparts(mfilename('fullpath')));
end
relpath = char(relpath);
relpath = strrep(relpath,'/',filesep);
relpath = strrep(relpath,'\',filesep);
p = fullfile(rootDir,'data',relpath);
end
