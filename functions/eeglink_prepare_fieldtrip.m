function [ok,msg,ftRoot] = eeglink_prepare_fieldtrip(interactive)
%EEGLINK_PREPARE_FIELDTRIP Prepare FieldTrip for EEGLINK source reconstruction.
if nargin < 1, interactive = true; end
ok = false; msg = ''; ftRoot = '';

ftdef = which('ft_defaults');
if ~isempty(ftdef), ftRoot = fileparts(ftdef); end

if isempty(ftRoot)
    try
        if ispref('EEGLINK','FieldTripPath')
            p = getpref('EEGLINK','FieldTripPath');
            if ischar(p) && isfile(fullfile(p,'ft_defaults.m')), ftRoot = p; end
        end
    catch
    end
end

if isempty(ftRoot) && interactive
    answer = questdlg( ...
        ['Source reconstruction requires FieldTrip.' newline newline ...
         'Select the folder that contains ft_defaults.m. EEGLINK will configure it automatically.'], ...
        'EEGLINK - FieldTrip required', ...
        'Select FieldTrip folder','Cancel','Select FieldTrip folder');
    if strcmp(answer,'Select FieldTrip folder')
        p = uigetdir(pwd,'Select FieldTrip folder (contains ft_defaults.m)');
        if ischar(p) && ~isequal(p,0)
            if isfile(fullfile(p,'ft_defaults.m'))
                ftRoot = p;
            elseif isfile(fullfile(p,'fieldtrip','ft_defaults.m'))
                ftRoot = fullfile(p,'fieldtrip');
            end
        end
    end
end

if isempty(ftRoot) || ~isfile(fullfile(ftRoot,'ft_defaults.m'))
    msg = ['FieldTrip was not found. Download FieldTrip, then select the folder ' ...
           'containing ft_defaults.m when EEGLINK asks for it.'];
    return
end

try, setpref('EEGLINK','FieldTripPath',ftRoot); catch, end

try
    addpath(ftRoot,'-begin');
    ft_defaults;
catch ME
    msg = sprintf('FieldTrip could not be initialized:\n%s',ME.message);
    return
end

required = {'ft_prepare_headmodel','ft_prepare_leadfield','ft_convert_units'};
missing = {};
for k=1:numel(required)
    if exist(required{k},'file')~=2, missing{end+1}=required{k}; end %#ok<AGROW>
end
if ~isempty(missing)
    msg = sprintf('The selected FieldTrip installation is incomplete. Missing: %s',strjoin(missing,', '));
    return
end

ok = true;
msg = 'FieldTrip is ready.';
end
