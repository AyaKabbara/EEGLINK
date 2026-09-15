function [ok,msg] = eeglink_check_source_dependencies(interactive)
if nargin<1, interactive=false; end
rootDir=getappdata(0,'EEGLINK_ROOT');
if isempty(rootDir), rootDir=fileparts(fileparts(mfilename('fullpath'))); end
req={fullfile(rootDir,'data','Inverse','tess_head.mat'), ...
     fullfile(rootDir,'data','Inverse','tess_outerskull.mat'), ...
     fullfile(rootDir,'data','Inverse','tess_innerskull.mat'), ...
     fullfile(rootDir,'data','Inverse','tess_cortex_pial_low.mat'), ...
     fullfile(rootDir,'data','Inverse','scout_Desikan-Killiany_68.mat')};
missing=req(~cellfun(@isfile,req));
if ~isempty(missing)
    ok=false; msg=sprintf('Missing EEGLINK source-model data:\n%s',strjoin("• "+string(missing),newline)); return
end
[ok,msg]=eeglink_prepare_fieldtrip(interactive);
end
