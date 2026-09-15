function report=eeglink_install_optional_toolboxes(whichOnes)
%EEGLINK_INSTALL_OPTIONAL_TOOLBOXES Install small optional toolboxes into external/.
%   report=eeglink_install_optional_toolboxes() installs/checks Microstate,
%   BCT and NBS. Large dependencies (EEGLAB, FieldTrip, BrainNet Viewer)
%   are deliberately NOT copied; EEGLINK asks for their external paths.
if nargin<1 || isempty(whichOnes), whichOnes={'microstate','bct','nbs'}; end
if ischar(whichOnes) || isstring(whichOnes), whichOnes=cellstr(whichOnes); end
report=struct();
for i=1:numel(whichOnes)
    key=lower(string(whichOnes{i}));
    try
        switch key
            case "microstate"
                [ok,msg]=eeglink_prepare_microstate(true);
            case "bct"
                [ok,msg]=eeglink_prepare_bct(true);
            case "nbs"
                [ok,msg]=eeglink_prepare_nbs(true);
            otherwise
                ok=false; msg=['Unknown optional toolbox: ' char(key)];
        end
    catch ME
        ok=false; msg=ME.message;
    end
    report.(matlab.lang.makeValidName(char(key)))=struct('ok',ok,'message',msg);
end
end
