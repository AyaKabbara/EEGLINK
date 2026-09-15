# Source Reconstruction

EEGLINK uses FieldTrip for the current source-reconstruction workflow.

## Steps
1. Select the EEG/epoch object to reconstruct.
2. Confirm electrode information.
3. Configure the head model and leadfield.
4. Select the inverse method and its parameters.
5. Run source reconstruction.
6. Extract atlas-level regional time series.
7. Inspect the reconstructed object in the Database tree.

Template-based reconstruction is convenient for demonstrations and studies without individual MRI, but it does not provide the anatomical precision of subject-specific head models.
