function [ok,msg,p]=eeglink_prepare_eeglab(interactive)
%EEGLINK_PREPARE_EEGLAB Locate EEGLAB + core plugins without bundling EEGLAB.
if nargin<1, interactive=true; end
p='';
required={'eeglab','pop_eegfiltnew','pop_runica','iclabel'};
if local_ok(required)
    ok=true; msg='EEGLAB, firfilt and ICLabel are available.'; return
end
try
    if ispref('EEGLINK','EEGLABPath'), p=getpref('EEGLINK','EEGLABPath'); end
catch
end
if ~isempty(p) && isfolder(p)
    addpath(p); addpath(genpath(fullfile(p,'plugins'))); rehash;
end
if local_ok(required)
    ok=true; msg='EEGLAB, firfilt and ICLabel are available.'; return
end
if interactive
    a=questdlg(['EEGLINK uses your existing EEGLAB installation. Select the EEGLAB folder ' ...
        '(the folder containing eeglab.m). EEGLINK will also add its plugins folder for firfilt and ICLabel.'], ...
        'EEGLINK - EEGLAB','Select EEGLAB folder','Cancel','Select EEGLAB folder');
    if strcmp(a,'Select EEGLAB folder')
        p=uigetdir(pwd,'Select EEGLAB folder (contains eeglab.m)');
        if isequal(p,0), p=''; end
        if ~isempty(p)
            addpath(p);
            if isfolder(fullfile(p,'plugins')), addpath(genpath(fullfile(p,'plugins'))); end
            rehash;
            try, setpref('EEGLINK','EEGLABPath',p); catch, end
        end
    end
end
missing=required(cellfun(@(f)isempty(which(f)),required));
ok=isempty(missing);
if ok
    msg='EEGLAB, firfilt and ICLabel are available.';
else
    msg=['Missing EEGLAB component(s): ' strjoin(missing,', ') '. Make sure firfilt and ICLabel are installed under EEGLAB/plugins.'];
end
end

function tf=local_ok(required)
tf=all(cellfun(@(f)~isempty(which(f)),required));
end
