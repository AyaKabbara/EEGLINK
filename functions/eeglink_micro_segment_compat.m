function EEG=eeglink_micro_segment_compat(EEG,algoVal,sortingFunction,Nstates,Nrepetitions,maxIterations,convThresh,polarity,determinism)
%EEGLINK_MICRO_SEGMENT_COMPAT Wrapper for the Microstate EEGLAB toolbox (MST1.0).
% Keeps the original scientific algorithms while working around path
% collisions affecting ordinary K-means on newer MATLAB releases.
if nargin<9, determinism=0; end
switch algoVal
    case 1  % ordinary K-means (requires Statistics and Machine Learning Toolbox)
        oldPath=path;
        c=onCleanup(@()path(oldPath)); %#ok<NASGU>
        statsDir=fullfile(matlabroot,'toolbox','stats','stats');
        if isfile(fullfile(statsDir,'kmeans.m'))
            addpath(statsDir,'-begin');
            try, clear kmeans; catch, end
        end
        try
            EEG=pop_micro_segment(EEG,'algorithm','kmeans','sorting',sortingFunction, ...
                'Nmicrostates',Nstates,'Nrepetitions',Nrepetitions,'max_iterations',maxIterations);
        catch ME
            if contains(lower(ME.message),'too many input arguments')
                error(['The ordinary K-means implementation is being shadowed by an incompatible kmeans.m on the MATLAB path. ' ...
                    'EEGLINK attempted to prioritize the MathWorks Statistics Toolbox version but the conflict remained. ' ...
                    'Choose Modified K-means (recommended for microstates) or remove the conflicting kmeans.m from the MATLAB path.']);
            end
            rethrow(ME)
        end
    case 2  % modified K-means
        EEG=pop_micro_segment(EEG,'algorithm','modkmeans','sorting',sortingFunction, ...
            'Nmicrostates',Nstates,'Nrepetitions',Nrepetitions,'max_iterations',maxIterations,'threshold',convThresh);
    case 3  % TAAHC (matches the popup order in Dyn_SL.fig)
        EEG=pop_micro_segment(EEG,'algorithm','taahc','sorting',sortingFunction, ...
            'Nmicrostates',Nstates,'polarity',polarity,'determinism',determinism);
    case 4  % variational microstates
        EEG=pop_micro_segment(EEG,'algorithm','varmicro','sorting',sortingFunction, ...
            'Nmicrostates',Nstates,'Nrepetitions',Nrepetitions,'max_iterations',maxIterations,'threshold',convThresh);
    otherwise
        error('Unknown microstate segmentation algorithm selection.');
end
end
