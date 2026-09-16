# EEGLINK

**An integrated MATLAB toolbox for EEG source-space network analysis**

EEGLINK provides a guided graphical workflow that links the major stages of EEG network analysis within a persistent project database. Subjects, EEG recordings, epochs, preprocessed signals, reconstructed cortical sources, connectivity matrices, graph measures, dynamic network states, and group-level results remain organized within the same workspace.

EEGLINK extends the EEGNET software lineage toward an integrated EEG-to-network workflow while preserving access to established methods from EEGLAB, FieldTrip, the Brain Connectivity Toolbox, Network-Based Statistics, and the Microstate EEGLAB toolbox.

## Main features

- Persistent hierarchical project/database tree
- Guided step-by-step workflow through contextual right-click actions
- Single-subject and multi-subject processing
- Standardized, configurable EEG preprocessing pipeline built on EEGLAB and ICLabel
- Continuous and epoched EEG workflows
- **Scalp EEG microstate segmentation** from channel-level EEG topographies
- FieldTrip-based cortical source reconstruction and atlas-based ROI signals
- Static and dynamic functional connectivity
- Interactive network visualization and graph-theoretical quantification
- **Brain Network States (BNS)** from dynamic source-connectivity patterns
- Group-level node statistics and edge-wise Network-Based Statistics (NBS)
- Project save/reload with processing provenance

## Guided EEG-to-network workflow

```text
EEG acquisition / imported recording
        ↓
Standardized preprocessing and cleaning
        ↓
        ├── Scalp Microstates
        │      (channel-level EEG topographies; no source reconstruction required)
        │
        └── Source reconstruction
                 ↓
             ROI time series
                 ↓
        Static / dynamic connectivity
                 ↓
     Network visualization + graph measures
                 ↓
        Brain Network States (BNS)
                 ↓
          Group analysis / NBS
```

The database tree is also a workflow guide: after selecting an object, its contextual menu presents the analyses that logically follow from that processing stage.

## Standardized preprocessing with user control

EEGLINK provides a common preprocessing sequence intended to make EEG cleaning more consistent across subjects and studies while retaining methodological flexibility. The pipeline uses EEGLAB-compatible processing and ICLabel and can perform filtering, optional notch filtering, data-driven bad-channel detection, re-referencing, ICA, ICLabel-based artifact classification/removal, and bad-channel interpolation.

The workflow supplies a coherent processing order and practical defaults, while the user can configure filtering choices and thresholds for artifact classes such as eye, muscle, cardiac, line-noise, and channel-related components. The selected settings, detected bad channels, and removed independent components are stored with the processed EEG for provenance.

## Scalp Microstates vs Brain Network States

These are two distinct analyses in EEGLINK:

- **Scalp Microstates** operate directly on channel-level EEG topographies. For spontaneous EEG, representative maps can be selected at Global Field Power (GFP) peaks and segmented into microstate classes. Source reconstruction is not required.
- **Brain Network States (BNS)** operate on dynamic connectivity matrices. The unique connectivity edges across time windows are used as features to identify recurring whole-network connectivity configurations.

This distinction allows EEGLINK to characterize temporal organization both at the scalp-topography level and at the source-space network level.

## Requirements

- MATLAB (R2026a)
- EEGLAB
- firfilt EEGLAB plugin
- ICLabel EEGLAB plugin
- FieldTrip

Analysis-specific dependencies:

- Brain Connectivity Toolbox (BCT) — graph measures
- Network-Based Statistics (NBS) — edge-wise group inference
- MICROSTATELAB — scalp EEG microstate analysis; legacy Microstate EEGLAB toolbox — BNS clustering compatibility

See [INSTALLATION.md](INSTALLATION.md) and [THIRD_PARTY_DEPENDENCIES.md](THIRD_PARTY_DEPENDENCIES.md).

## Installation

1. Clone or download EEGLINK.
2. Open MATLAB and change the working directory to the EEGLINK root folder.
3. Run:

```matlab
eegLink
```

EEGLINK can locate/configure the external toolboxes when they are first required.

## Documentation

- [GitHub Wiki](https://github.com/AyaKabbara/EEGLINK/wiki)
- [USER_GUIDE.md](USER_GUIDE.md)
- [QUICKSTART.md](QUICKSTART.md)
- [INSTALLATION.md](INSTALLATION.md)
- [THIRD_PARTY_DEPENDENCIES.md](THIRD_PARTY_DEPENDENCIES.md)

## Citation

The reference publication for EEGLINK is currently in preparation. Citation information will be updated upon publication. See [CITATION.cff](CITATION.cff).

## Development

**Aya Kabbara** — Lead Developer  
**Mahmoud Hassan** — Scientific Supervision & Development

### Software lineage
EEGLINK extends the EEGNET framework for M/EEG connectome analysis developed by Hassan, Shamas, and colleagues.

### Project support
- Institute of Clinical Neuroscience of Rennes (INCR)
- MINDig
- Dimagh Academy

## Repository

https://github.com/AyaKabbara/EEGLINK
