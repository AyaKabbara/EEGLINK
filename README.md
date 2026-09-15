# EEGLINK R2026a

**A project-oriented MATLAB platform for EEG-to-brain-network analysis**

EEGLINK R2026a provides a graphical workflow for organizing and analyzing EEG data from individual recordings to source-space brain networks and group-level inference. The redesigned release is centered on a persistent project database that keeps subjects, EEG signals, epochs, preprocessed data, reconstructed sources, connectivity matrices, network results, and study-level outputs linked within the same workspace.

> **Release status:** manuscript / pre-release build. The single-subject workflow has been exercised end-to-end. Multi-subject, group-analysis, and clean-machine installation validation are being finalized before the tagged public release.

## Highlights

- Persistent hierarchical project/database tree
- Single-subject and multi-subject / batch workflows
- EEG preprocessing with EEGLAB-compatible routines and ICLabel support
- Resting-state and task-related epoch workflows
- FieldTrip-based source reconstruction
- ROI time-series extraction using cortical atlases
- Static and dynamic functional connectivity
- Interactive connectivity and network visualization
- Graph-theoretical quantification
- Group-level node statistics and edge-wise Network-Based Statistics (NBS)
- Dynamic brain-network-state analysis
- Save / reload of EEGLINK project data

## R2026a interface

The R2026a graphical interface uses a unified workflow navigation rail together with a persistent database tree and dedicated information and visualization panels.

**Publication screenshots are being refreshed for the R2026a UI freeze.** The final image will replace the temporary preview in `docs/images/` before the tagged release.

## Typical workflow

```text
EEG recordings
   ↓
Preprocessing and epoching
   ↓
Source reconstruction
   ↓
ROI time series
   ↓
Static / dynamic connectivity
   ↓
Network visualization and graph measures
   ↓
Group analysis / NBS / dynamic brain-network states
```

The same project can contain several subjects. Major processing stages can be applied to a selected signal/epoch or launched across multiple subjects using the batch workflow.

## Requirements

### Development / current test target

- MATLAB R2026a
- Windows

Additional operating-system and clean-machine validation is ongoing for the public release.

### External dependencies

EEGLINK uses established community toolboxes rather than reimplementing all algorithms.

**User-managed dependencies**

- EEGLAB
- firfilt EEGLAB plugin
- ICLabel EEGLAB plugin
- FieldTrip

**Small optional toolboxes expected under `external/`**

- Brain Connectivity Toolbox (BCT)
- Network-Based Statistics (NBS)
- Microstate EEGLAB toolbox

BrainNet Viewer is optional for selected legacy visualization workflows; the redesigned single-subject network visualization and graph quantification have internal renderers.

See [INSTALLATION.md](INSTALLATION.md) and [THIRD_PARTY_DEPENDENCIES.md](THIRD_PARTY_DEPENDENCIES.md).

## Installation

1. Download or clone EEGLINK.
2. Open MATLAB R2026a.
3. Change the MATLAB working directory to the EEGLINK root folder.
4. Run:

```matlab
eegLink
```

On first use, EEGLINK can ask for the locations of external user-managed toolboxes and stores the selected paths for later sessions.

For a clean startup after switching between development copies:

```matlab
close all force
clear classes
clear functions
rehash
rehash toolboxcache
eeglink_reset_session
eegLink
```

## Project organization

A typical subject branch may contain:

```text
Subjects
└── Subject_01
    ├── EEG
    ├── EEG_preprocessed
    │   ├── Epoch_1
    │   ├── Epoch_2
    │   └── ...
    ├── Reconstructed sources
    ├── Connectivity
    └── Derived network results
```

Group definitions and study-level outputs are maintained alongside subject-level data so that cohort analyses remain connected to their upstream results.

## Documentation

The current user documentation is maintained in the [EEGLINK GitHub Wiki](https://github.com/AyaKabbara/EEGLINK/wiki). Source Markdown pages for the Wiki are also provided in `docs/wiki/`.


- [USER_GUIDE.md](USER_GUIDE.md) — detailed step-by-step guide for the complete graphical workflow
- [QUICKSTART.md](QUICKSTART.md) — short workflow summary
- [INSTALLATION.md](INSTALLATION.md) — installation and dependency setup
- [THIRD_PARTY_DEPENDENCIES.md](THIRD_PARTY_DEPENDENCIES.md) — external toolbox notes


## Reproducibility and validation

The R2026a manuscript release is being validated at three levels:

1. end-to-end single-subject execution;
2. multi-subject / batch and group-level analysis;
3. installation and execution from a clean MATLAB environment.

The tagged public release will document the exact validated configuration and known limitations.

## Reporting problems

Please open a GitHub issue and include:

- MATLAB version
- operating system
- EEGLINK release / commit
- processing stage
- complete MATLAB error message
- minimal steps needed to reproduce the problem

## Citation

A new manuscript describing EEGLINK R2026a is in preparation. Citation metadata will be updated when the manuscript / archived release identifier is available. See [CITATION.cff](CITATION.cff).

## Authors

Aya Kabbara, Julien Modolo, and Mahmoud Hassan.

## Repository

Public repository: https://github.com/AyaKabbara/EEGLINK
