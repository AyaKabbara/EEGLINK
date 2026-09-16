# Preprocessing

EEGLINK provides a standardized and configurable EEG-cleaning workflow built on EEGLAB and ICLabel.

## Why a guided preprocessing pipeline?
EEG preprocessing often varies across laboratories and studies. EEGLINK organizes commonly used cleaning operations into a consistent processing order so that the same workflow can be applied across subjects, while keeping important thresholds and methodological choices under user control.

## Processing sequence
Depending on the options selected by the user, EEGLINK can perform:

1. high-pass and low-pass filtering;
2. optional notch filtering;
3. automatic bad-channel detection based on channel variability and correlation with the remaining channels;
4. temporary removal of detected bad channels before ICA;
5. average re-referencing when selected;
6. ICA using EEGLAB;
7. ICLabel classification of independent components;
8. automatic removal of components exceeding the user-defined artifact thresholds;
9. spherical interpolation of bad channels when selected;
10. re-application of the average reference after interpolation when required.

## User-configurable artifact criteria
The user can control the ICLabel thresholds used for artifact classes such as eye, muscle, cardiac, line-noise, and channel-related components. This provides a standardized workflow without forcing a single threshold on every dataset.

## Provenance
EEGLINK stores the preprocessing settings, detected bad channels, and removed independent components in the processed EEG structure. The cleaned signal appears in the Database tree as `EEG_preprocessed` (or as a preprocessed epoch), from which the user can continue to scalp microstates, source reconstruction, or other appropriate analyses.
