# Scalp Microstates

EEGLINK supports classical EEG microstate segmentation directly from **channel-level scalp EEG**, without requiring source reconstruction.

## Concept
Scalp microstates describe recurring quasi-stable EEG topographies. EEGLINK uses MICROSTATELAB for standardized resting-state scalp microstate identification and visualization. For spontaneous EEG, representative topographies can be selected at Global Field Power (GFP) peaks before clustering. MICROSTATELAB performs GFP-peak based identification of resting-state microstate maps and supports individual, mean and grand-mean maps, backfitting and temporal quantification in its native workflow.

## Run the analysis
1. Select `EEG`, `EEG_preprocessed`, or an epoch in the Database tree.
2. Open **Study → Scalp Microstates**, or right-click the selected EEG object and choose **Scalp microstate segmentation**.
3. Choose spontaneous EEG or ERP/epoched EEG data selection.
4. Set the number of microstates and segmentation parameters.
5. For spontaneous EEG, configure the GFP peak-selection parameters if required.
6. Run the analysis.
7. Inspect the resulting scalp topographies.

## Scalp Microstates are not Brain Network States
**Scalp Microstates** cluster spatial voltage topographies across EEG channels.  
**Brain Network States (BNS)** cluster dynamic source-connectivity configurations represented by network edges.

Use Scalp Microstates when the scientific question concerns recurring EEG scalp topographies. Use BNS after source reconstruction and dynamic connectivity when the scientific question concerns recurring configurations of functional brain networks.
