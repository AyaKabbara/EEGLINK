# Brain Network States

Brain Network States (BNS) summarize recurrent configurations of dynamic functional connectivity. They are distinct from classical scalp EEG microstates.

For each symmetric connectivity matrix, EEGLINK retains the non-redundant upper-triangular edges. With 68 ROIs, each time window therefore contains **2,278 unique undirected edges**. These edge patterns are clustered across windows, and each state centroid is reconstructed as an ROI × ROI network for visualization.

## Workflow
1. Compute dynamic source connectivity.
2. Open Brain Network States.
3. Select the clustering settings and candidate number of states.
4. Run segmentation.
5. Inspect the temporal state sequence.
6. Open State 1, State 2, State 3, etc. to visualize representative networks.
