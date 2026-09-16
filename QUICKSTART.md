# EEGLINK Quick Start

1. In MATLAB, change to the EEGLINK folder and run `eegLink`.
2. Create a subject and import the EEG recording.
3. Use the Database tree and right-click the selected object to move to the next processing stage.
4. Preprocess the EEG using the EEGLINK standardized cleaning workflow. Filtering, bad-channel handling, referencing, ICA/ICLabel artifact removal, and interpolation can be configured by the user.
5. From channel-level EEG, choose **Scalp Microstates** when you want to segment recurring scalp topographies without source reconstruction.
6. For network analysis, reconstruct cortical sources, extract ROI signals, and compute static or dynamic connectivity.
7. Visualize connectivity matrices/networks and quantify graph properties.
8. From dynamic connectivity, use **Brain Network States (BNS)** to identify recurring connectivity configurations.
9. Use Group Analysis for node-wise statistics and NBS when comparing cohorts.
10. Save the EEGLINK project to preserve the organized analysis tree and derived results.

**Important distinction:** Scalp Microstates analyze EEG channel topographies; Brain Network States analyze dynamic connectivity patterns in network space.
