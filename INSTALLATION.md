# Installing EEGLINK

## 1. MATLAB

EEGLINK is distributed as a MATLAB toolbox/application. The current package is configured for MATLAB R2026a.

## 2. Download EEGLINK

Clone the repository or download the repository ZIP and extract it to a local folder with write permission.

## 3. Install the main scientific dependencies

EEGLINK integrates established external toolboxes. Install:

- **EEGLAB** — EEG data structures and preprocessing functions
- **firfilt** — EEGLAB filtering plugin
- **ICLabel** — EEGLAB plugin for automatic ICA component classification
- **FieldTrip** — source reconstruction and related source-space operations

Analysis-specific modules also use:

- **Brain Connectivity Toolbox (BCT)** — graph-theoretical measures
- **Network-Based Statistics (NBS)** — edge-wise group inference
- **MICROSTATELAB** — scalp EEG microstate analysis. The legacy Microstate EEGLAB toolbox remains a separate compatibility dependency for the current BNS clustering path

EEGLINK can request the location of user-managed toolboxes when they are first required. The small analysis-specific toolboxes can be placed/configured under `external/` using the EEGLINK preparation helpers.

See `THIRD_PARTY_DEPENDENCIES.md` for the role of each dependency.

## 4. Start EEGLINK

Open MATLAB, change to the EEGLINK root directory, and run:

```matlab
eegLink
```

The entry point is case-sensitive on systems that use case-sensitive file names: `eegLink`.

## 5. Recommended first workflow

1. Create a subject and import EEG.
2. Inspect the recording and channel information.
3. Right-click the EEG object and select **Pre-process EEG**.
4. Configure the EEGLINK preprocessing settings and run the cleaning pipeline.
5. Continue from the resulting `EEG_preprocessed` object.
6. For channel-level temporal topographies, choose **Scalp microstate segmentation**.
7. For source-space analysis, choose **Reconstruct sources**, followed by connectivity and network analysis.
8. For dynamic connectivity, use **Brain Network States** to identify recurring connectivity configurations.

## 6. Dependency roles

### EEGLAB + ICLabel
Used by the standardized preprocessing workflow. ICLabel is required when ICA-based automatic component classification is selected.

### FieldTrip
Used for source reconstruction and source-space processing.

### Microstate EEGLAB toolbox
Used for scalp EEG microstate segmentation. EEGLINK also reuses its segmentation algorithms for Brain Network States, where the input features are connectivity edges rather than scalp channels.

### BCT and NBS
BCT supports graph measures. NBS supports edge-wise statistical comparison of networks between groups.

## 7. MATLAB path

Avoid keeping several copies of EEGLINK simultaneously on the MATLAB path. If switching between folders, restart the session or run `eeglink_reset_session` before launching EEGLINK again.
