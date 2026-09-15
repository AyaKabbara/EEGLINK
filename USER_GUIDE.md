# EEGLINK R2026a — User Guide

This guide describes the recommended graphical workflow in EEGLINK R2026a, from project creation and EEG import to source reconstruction, connectivity, network analysis, and group-level studies.

> **Release status:** manuscript / pre-release build. The end-to-end single-subject workflow has been exercised. Multi-subject, group-analysis, and clean-machine validation are being finalized for the tagged release.

---

## 1. Start EEGLINK

1. Install MATLAB R2026a.
2. Download or clone the EEGLINK repository.
3. Open MATLAB and set the current folder to the EEGLINK root directory.
4. Run:

```matlab
eegLink
```

On first use, EEGLINK may ask for paths to user-managed dependencies such as EEGLAB and FieldTrip. The selected locations are stored for later sessions.

If MATLAB has cached classes or functions from an older EEGLINK copy, use:

```matlab
close all force
clear classes
clear functions
rehash
rehash toolboxcache
eeglink_reset_session
eegLink
```

See [INSTALLATION.md](INSTALLATION.md) for dependency details.

---

## 2. Understand the main window

EEGLINK is organized around four visual areas:

1. **Database tree** — subjects and all derived data products.
2. **Workflow navigation** — main analysis stages such as Load EEG, Preprocess, Sources, Connectivity, Network, Microstates / Dynamic Analysis, Group, and Save.
3. **Information panel** — metadata for the item currently selected in the database tree.
4. **Visualization panel** — signal, matrix, network, or result associated with the selected database item.

The database tree is the central data selector. Before launching an operation, select the subject, EEG signal, epoch, source result, or connectivity result that should be used as input.

**Planned screenshot:** `docs/images/main_interface.png`

---

## 3. Create a subject and load EEG

### 3.1 Create a new subject

1. Click **Load EEG**.
2. Create a new subject when prompted.
3. Enter the subject identifier / name.
4. Confirm the subject creation.

The new subject appears in the database tree.

### 3.2 Import the EEG recording

1. Select the newly created subject.
2. Choose the EEG file format and browse to the recording.
3. If required by the selected format, provide the channel-location file.
4. Confirm the import.

The imported continuous EEG is added under the subject branch.

### 3.3 Check the imported data

Select the EEG node and verify the information panel, including:

- number of electrodes;
- number of samples;
- sampling rate;
- data type / selected item.

Use the visualization panel to inspect the signal before continuing.

---

## 4. Choose the processing order

EEGLINK supports two common workflows:

### Workflow A — epoch first

```text
EEG
└── Epoch_n
    └── Preprocessed Epoch_n
```

This is useful when preprocessing is intended to operate on individual task or resting-state segments.

### Workflow B — preprocess continuous EEG first

```text
EEG
└── EEG_preprocessed
    ├── Epoch_1
    ├── Epoch_2
    └── ...
```

This is useful when a continuous recording is cleaned first and then segmented.

Always use the database tree to verify which branch is selected before launching the next operation.

---

## 5. Divide EEG into epochs

1. Select the continuous EEG or preprocessed continuous EEG to segment.
2. Launch **Divide into epochs / Segment**.
3. Choose the segmentation mode appropriate for the experiment.

### 5.1 Resting-state recordings

Specify:

- epoch length;
- overlap, if required.

### 5.2 Task-related recordings

Use the event information available for the recording / task and define the required event-centered segmentation parameters.

4. Run the segmentation.
5. Confirm that the resulting `Epoch_n` nodes appear under the correct parent branch.
6. Select one resulting epoch and verify its sample count and sampling rate in the information panel.

**Important:** an epoch created from `EEG_preprocessed` remains associated with that preprocessed branch.

---

## 6. Preprocess EEG

EEGLINK can preprocess a selected continuous EEG signal or selected epoch.

### 6.1 Process one selected signal / epoch

1. Select the EEG or epoch in the database tree.
2. Click **Preprocess**.
3. Choose **Selected subject / signal** when the processing-scope selector is shown.
4. Configure the preprocessing parameters.
5. Run the preprocessing.

The current R2026a preprocessing workflow uses EEGLAB-compatible routines and supports ICA with ICLabel when the required dependencies are available.

The resulting item is added to the same subject branch as a preprocessed EEG or preprocessed epoch.

### 6.2 Process multiple subjects

1. Click **Preprocess**.
2. Choose **Multiple subjects / batch**.
3. Select the subjects / signals to process.
4. Define a common preprocessing configuration.
5. Run the batch.

The objective is to apply a consistent preprocessing workflow while retaining subject-level outputs in the EEGLINK project.

**Planned screenshot:** `docs/images/preprocessing_batch.png`

---

## 7. Compute / define noise covariance when required

For inverse solutions requiring a noise covariance matrix:

1. Select the appropriate EEG or epoch.
2. Choose the noise-covariance operation from the available contextual / reconstruction workflow.
3. Define the time range or data segment used for covariance estimation.
4. Compute and retain the covariance result for source reconstruction.

If no empirical covariance is used, the selected inverse workflow may use its configured default. The final manuscript / release documentation will identify the exact recommended configuration used for validation.

---

## 8. Reconstruct cortical sources

Source reconstruction in R2026a is based on FieldTrip-backed routines.

### 8.1 Single selected item

1. Select a preprocessed EEG or preprocessed epoch.
2. Click **Sources**.
3. Choose **Selected subject / signal**.
4. Configure the source-reconstruction options, including the available head model / anatomy, inverse method, conductivity values, and atlas / ROI extraction options.
5. Run the reconstruction.

Depending on the chosen method, EEGLINK computes / uses the forward model, inverse operator, and regional source time series.

### 8.2 Multiple subjects

1. Click **Sources**.
2. Choose **Multiple subjects / batch**.
3. Select the subjects / epochs.
4. Define a common reconstruction configuration.
5. Run the batch.

Source-derived data are returned to the relevant subject branches.

**Planned screenshot:** `docs/images/source_reconstruction.png`

---

## 9. Compute functional connectivity

Connectivity is computed from reconstructed regional signals.

1. Select the appropriate source / ROI time-series result.
2. Click **Connectivity**.
3. Choose selected-item or multi-subject processing when available.
4. Choose the connectivity measure.
5. Select one or more frequency bands or define a custom band where supported.
6. Select **static** and/or **dynamic** connectivity.
7. For dynamic analysis, configure the window / overlap settings exposed by the form.
8. Run the computation.

Static connectivity results are stored as network matrices. Dynamic connectivity results contain a sequence of connectivity matrices across time windows.

Select a connectivity result in the database tree to inspect the matrix in the visualization panel.

**Planned screenshot:** `docs/images/connectivity.png`

---

## 10. Visualize a network

1. Select a connectivity matrix in the database tree.
2. Open **Visualize Network**.
3. Choose the threshold type and value.
4. Inspect the retained nodes / edges on the cortical / network representation.
5. Adjust the threshold interactively as needed.

The redesigned single-subject renderer is internal to EEGLINK; selected legacy workflows can still use optional external visualization tools.

**Planned screenshot:** `docs/images/network_visualization.png`

---

## 11. Quantify the network with graph measures

1. Select a connectivity result.
2. Open **Quantify Graph / Network**.
3. Select a graph measure supported by the current build, such as strength, degree, clustering, betweenness, or hub-related metrics where available.
4. Choose the network threshold.
5. Compute the metric.
6. Inspect the resulting node values / highlighted regions.

For graph quantification, the R2026a display emphasizes node-level metric values rather than drawing every network edge.

---

## 12. Dynamic brain-network-state analysis

EEGLINK can characterize recurrent configurations in time-varying functional connectivity.

This analysis is distinct from classical scalp EEG microstates:

- **EEG microstates** segment recurrent scalp-potential topographies.
- **Brain Network States (BNS)** segment recurrent configurations derived from dynamic connectivity.

For connectivity-based network-state analysis:

1. Compute dynamic connectivity for the required subject(s) / epochs.
2. Open the dynamic-analysis workflow.
3. Choose the data / epochs to include.
4. Configure the segmentation / clustering settings exposed by the analysis form.
5. Run the analysis.
6. Inspect the estimated state patterns and their temporal sequence / occurrence.

The final release documentation will specify the validated default algorithm and parameterization used in the accompanying manuscript.

---

## 13. Classical EEG microstate analysis

Where the classical EEG-microstate workflow is used, the input should be an EEG-channel topographic signal rather than a connectivity matrix.

1. Select the appropriate EEG / epoch / preprocessed EEG item.
2. Open the microstate analysis workflow.
3. Configure the segmentation options and number of states.
4. Run the analysis.
5. Inspect the resulting topographies and temporal descriptors.

The UI and input validation for this workflow are being finalized for the tagged R2026a release.

---

## 14. Create and process groups

EEGLINK is designed to retain subject-level results so that selected subjects can subsequently enter cohort-level analyses.

Before starting a group analysis:

1. Complete the required subject-level processing for all subjects.
2. Verify that equivalent connectivity / graph outputs exist across subjects.
3. Define / select the subjects belonging to each study group.
4. Launch **Group Analysis**.

**Planned screenshot:** `docs/images/group_analysis.png`

---

## 15. Node-wise group analysis

Node-level analysis compares subject-level graph measures between groups.

1. Open **Group Analysis**.
2. Select the two groups / conditions.
3. Choose node-wise analysis.
4. Select the graph measure and frequency band / network type required for the study.
5. Configure the available statistical / multiple-comparison options.
6. Run the comparison.
7. Inspect the significant nodes / regions and corresponding statistical output.

---

## 16. Edge-wise group analysis with NBS

Network-Based Statistics (NBS) is used for edge-level group inference.

1. Make sure NBS is installed / available according to [THIRD_PARTY_DEPENDENCIES.md](THIRD_PARTY_DEPENDENCIES.md).
2. Open **Group Analysis**.
3. Select the study groups.
4. Choose edge-wise / NBS analysis.
5. Configure the statistical threshold and permutation parameters available in the form.
6. Run NBS.
7. Inspect the significant connected network component(s) and associated statistical results.

---

## 17. Save and reload an EEGLINK project

Use **Save** to preserve the EEGLINK project / database after processing.

A saved project is intended to retain the relationship among:

- subjects;
- EEG recordings;
- epochs;
- preprocessed signals;
- source results;
- connectivity results;
- derived network / study results.

When reopening a project, verify the external-toolbox paths if the project has been moved to another computer.

---

## 18. Recommended workflow for a new study

For a typical cohort-level source-connectivity study:

```text
Create project
  ↓
Create / import subjects
  ↓
Inspect EEG
  ↓
Preprocess and/or epoch
  ↓
Source reconstruction
  ↓
ROI time-series extraction
  ↓
Static / dynamic connectivity
  ↓
Visual inspection + graph quantification
  ↓
Group definitions
  ↓
Node statistics / NBS / dynamic network states
  ↓
Save project and export final results
```

For several subjects, use the batch workflow at the preprocessing, source, and connectivity stages whenever the same parameters should be applied consistently across the cohort.

---

## 19. Troubleshooting

### Main EEGLINK window appears behind another form

Bring the main EEGLINK window to the front after closing the child dialog. R2026a includes explicit main-window restoration logic, but this behavior is still being checked across workflows during the pre-release stage.

### EEGLAB / ICLabel is not found

Verify the EEGLAB path and confirm that the required firfilt / ICLabel plugins are installed. Restart EEGLINK after changing the dependency path.

### FieldTrip is not found

Verify the FieldTrip directory selected during setup and make sure `ft_defaults` can run from MATLAB.

### MATLAB reports functions / classes from another EEGLINK copy

Run the clean-start sequence shown in Section 1 and make sure only the intended EEGLINK folder is on the MATLAB path.

### NBS temporary-folder error

Use the R2026a NBS setup logic and ensure the NBS directory is writable. Current builds create the expected temporary directory automatically.

### A derived epoch shows the wrong continuous-data sample count

Make sure you are running the current R2026a build. Epochs created from preprocessed continuous EEG must be read from the preprocessed-epoch branch rather than from the raw-epoch container.

---

## 20. What will be added before the tagged public release

Before the final tagged R2026a release, this guide will be completed with publication-quality screenshots for every major workflow and the exact tested software / dependency versions. The final guide will be synchronized with the manuscript figures and GitHub release.
