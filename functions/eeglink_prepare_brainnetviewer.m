function [ok,msg]=eeglink_prepare_brainnetviewer(interactive)
%EEGLINK_PREPARE_BRAINNETVIEWER Add BrainNet Viewer only for legacy BrainNet callbacks.
if nargin<1, interactive=true; end
if ~isempty(which('BrainNet'))
    ok=true; msg='BrainNet Viewer is available.'; return
end
p='';
try, if ispref('EEGLINK','BrainNetViewerPath'), p=getpref('EEGLINK','BrainNetViewerPath'); end, catch, end
if ~isempty(p) && isfolder(p), addpath(genpath(p)); end
if ~isempty(which('BrainNet'))
    ok=true; msg='BrainNet Viewer is available.'; return
end
if interactive
    answer=questdlg(['This legacy visualization requires BrainNet Viewer. ' ...
        'Select the BrainNet Viewer folder containing BrainNet.m.'], ...
        'EEGLINK - BrainNet Viewer','Select BrainNet Viewer folder','Cancel','Select BrainNet Viewer folder');
    if strcmp(answer,'Select BrainNet Viewer folder')
        p=uigetdir(pwd,'Select BrainNet Viewer folder');
        if isequal(p,0), p=''; end
        if ~isempty(p)
            addpath(genpath(p));
            try, setpref('EEGLINK','BrainNetViewerPath',p); catch, end
        end
    end
end
ok=~isempty(which('BrainNet'));
if ok, msg='BrainNet Viewer is available.'; else, msg='BrainNet.m was not found.'; end
end
