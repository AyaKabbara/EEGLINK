# EEGLINK third-party dependencies

EEGLINK integrates established scientific software rather than reimplementing all underlying algorithms. Third-party packages retain their own licenses and citation requirements.

| Dependency | Role in EEGLINK | Installation |
|---|---|---|
| EEGLAB | EEG structures, filtering, ICA and preprocessing functions | User-managed |
| firfilt | EEGLAB filtering support | EEGLAB plugin |
| ICLabel | Automatic classification of ICA components | EEGLAB plugin |
| FieldTrip | Source reconstruction and source-space processing | User-managed |
| Brain Connectivity Toolbox (BCT) | Graph-theoretical network measures | Configure under `external/BCT` or on MATLAB path |
| Network-Based Statistics (NBS) | Edge-wise group network inference | Configure under `external/NBS1.2` or on MATLAB path |
| Microstate EEGLAB toolbox | Scalp microstate segmentation and segmentation algorithms used for BNS | Configure under `external/Microstate-EEGlab-toolbox` or select an existing installation |
| BrainNet Viewer | Optional network visualization | User-managed / optional |

## Microstate dependency: two EEGLINK uses

The Microstate EEGLAB toolbox supports two conceptually different workflows inside EEGLINK:

1. **Scalp Microstates** — segmentation of channel-level EEG topographies. For spontaneous EEG, GFP-peak maps can be selected before clustering.
2. **Brain Network States (BNS)** — segmentation algorithms are applied to vectors of unique connectivity edges across dynamic connectivity windows. These are network states, not scalp microstates.

EEGLINK keeps the two workflows separate in the interface and documentation.

## Citations

When publishing analyses performed with EEGLINK, cite EEGLINK and the external methods/toolboxes relevant to the analysis. Consult the original package documentation for the appropriate citation and license information.

## MICROSTATELAB for Scalp Microstates
EEGLINK's **Scalp Microstates** pathway uses the official MICROSTATELAB EEGLAB plugin by Koenig and colleagues (`ThomasKoenigBern/microstates`). EEGLINK can install the official repository into `external/MICROSTATELAB` on first use or use an existing installation. The current Brain Network States (BNS) compatibility path remains separate and is not redefined as scalp microstate analysis.
