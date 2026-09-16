# Brain Network States

Brain Network States (BNS) summarize recurrent configurations of **dynamic functional connectivity**. They are distinct from classical scalp EEG microstates.

## Input representation
For each dynamic connectivity window, EEGLINK extracts the nonredundant upper-triangular connectivity edges. For an atlas with `N` ROIs, each window is represented by `N(N-1)/2` unique undirected edges. These edge vectors are then segmented into recurrent connectivity patterns.

## Workflow
1. Reconstruct cortical source activity.
2. Extract atlas-based ROI signals.
3. Compute dynamic connectivity for the desired frequency band.
4. Open **Brain Network States**.
5. Configure the number/range of states and segmentation parameters.
6. Run the analysis.
7. Inspect the state sequence and the network pattern associated with each state.

## Difference from Scalp Microstates
- **Scalp Microstates:** channels × time/topographies; no source reconstruction required.
- **Brain Network States:** connectivity edges × dynamic windows; requires connectivity matrices.

The Microstate EEGLAB segmentation algorithms can be used in both workflows, but the features being clustered and the scientific interpretation are different.
