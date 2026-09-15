
function status = eeglink_check_core_dependencies(showDialog)
% Core EEGLINK dependencies for current Load + Preprocess workflow.
if nargin<1, showDialog=true; end

checks = {
    'EEGLAB',          'eeglab';
    'EEGLAB firfilt',  'pop_eegfiltnew';
    'EEGLAB runica',   'pop_runica';
    'ICLabel',         'iclabel'
    };

status = struct();
missing = strings(0);

for k=1:size(checks,1)
    label=checks{k,1};
    fn=checks{k,2};
    ok=(exist(fn,'file')==2);
    fld=matlab.lang.makeValidName(label);
    status.(fld)=ok;
    if ~ok
        missing(end+1)=string(label); %#ok<AGROW>
    end
end

if showDialog && ~isempty(missing)
    msg = sprintf(['EEGLINK needs the following for Load/Preprocess:\n\n%s\n\n' ...
        'Add/install them on the MATLAB path and restart EEGLINK.'], ...
        strjoin("• "+missing,newline));
    warndlg(msg,'EEGLINK dependencies');
end
end
