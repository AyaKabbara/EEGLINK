## Pass 25.12
- Fixed NBS edge-wise group analysis when `external/NBS1.2/S.mat` is absent. EEGLINK now uses `S=[]`, which is supported by NBS v1.2 command-line execution, instead of failing before `NBSrun`.
- Keeps absolute temp/design/connectivity file paths for NBS.

# Changelog

## R2026a Publication Freeze — Pass 25.11
- Fixed Brain Network State buttons (State 1/2/3) failing with `Dot indexing is not supported for variables of type double`.
- BNS network-state rendering now loads the bundled atlas through the same `eeglink_load_atlas_visualization` path used by the standard Network viewer.
- Hardened native network renderers to accept either atlas structs (`.centroids`) or numeric N×3 coordinates.
- No change to BNS clustering results or state sequence; this pass fixes visualization only.


## R2026a manuscript / pre-release

### Interface and project workflow
- Redesigned main interface with navy workflow navigation.
- Persistent database tree retained as the primary data/project browser.
- Unified Information and Visualization panels.
- Added selected-subject versus multi-subject/batch workflow launchers.
- Modernized network visualization and graph-quantification dialogs.

### Preprocessing
- Updated EEGLAB-based preprocessing integration.
- Added ICLabel workflow checks after ICA decomposition.
- Improved support for preprocessing continuous EEG and individual epochs.

### Source reconstruction
- Reworked source reconstruction around FieldTrip.
- Added BEM/source-model integration and ROI time-series extraction.
- Corrected conductivity ordering and inverse/source extraction paths.

### Connectivity and networks
- Static and dynamic connectivity workflows retained and modernized.
- Added cleaner dynamic-connectivity visualization.
- Added internal network rendering and graph-metric visualization.

### Group and dynamic analysis
- Updated NBS path/temp-folder handling for group edge analysis.
- Added BCT preparation for graph-based analyses.
- Retained dynamic brain-network-state workflow and microstate-toolbox integration.

### MATLAB R2026a compatibility
- Replaced removed legacy tree behavior with compatibility classes.
- Removed obsolete RunICA arguments incompatible with current EEGLAB/MATLAB workflows.
- Added path/session reset helpers for development-version switching.

## Pass 25.8 — Brain Network States results viewer
- Redesigned Brain Network States results into a clean publication-style window.
- Fixed state-network visualization for upper-triangle edge representation (e.g., 2278 edges for 68 ROIs).
- Reconstructs the symmetric ROI-by-ROI matrix before network rendering instead of invalid square reshape.
- Faster exploratory defaults: 3–6 states, 20 repetitions, 300 maximum iterations.
