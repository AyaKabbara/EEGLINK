# Preprocessing

The preprocessing workflow uses EEGLAB-based functions and ICLabel where applicable.

## Typical workflow
1. Select continuous EEG or epochs.
2. Configure filtering and channel handling.
3. Apply re-referencing as required by the study.
4. Run ICA when requested.
5. Use ICLabel/visual quality control before rejecting components.
6. Inspect the resulting preprocessed object and save the project.

Preprocessing choices are study-dependent; EEGLINK does not replace methodological quality control.
