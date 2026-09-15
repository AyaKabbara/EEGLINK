# Quick Start — EEGLINK R2026a

For the complete step-by-step instructions, see [USER_GUIDE.md](USER_GUIDE.md).

## Single-subject workflow

1. **Load EEG** — create a new subject and import the recording.
2. **Preprocess** — select the continuous EEG or an epoch and configure preprocessing.
3. **Epoch** — segment continuous EEG for resting-state or task-related analysis as appropriate.
4. **Sources** — reconstruct cortical activity with the FieldTrip-based source workflow.
5. **Connectivity** — compute static and/or dynamic functional connectivity in the required frequency band(s).
6. **Network** — visualize the resulting network and quantify graph measures.
7. **Save** — save the EEGLINK project/database.

EEGLINK supports both common provenance paths:

```text
EEG → epochs → preprocessed epochs
```

and

```text
EEG → preprocessed EEG → epochs
```

The database tree preserves the branch from which each derived item was generated.

## Multi-subject workflow

For major processing stages, choose **Multiple subjects / batch** instead of the selected-subject workflow. The batch interface is intended to apply a consistent processing configuration across a cohort while preserving subject-level outputs in the project database.

## Group analysis

After subject-level networks have been generated, EEGLINK supports study-level analysis including:

- node-wise comparison of graph measures;
- edge-wise Network-Based Statistics (NBS);
- dynamic brain-network-state analysis.

## Tip

Use the database tree as the explicit data selector. Right-clicking a signal, epoch, source result, or connectivity result exposes context-specific operations.
