
> **Current pre-release packaging status (14 Sep 2026):** the `external/BCT`, `external/NBS1.2`, and `external/Microstate-EEGlab-toolbox` directories in this archive are placeholders only. The upstream source files are **not yet bundled**. Do not describe these dependencies as bundled until the actual source distributions and their licenses are included.

# Third-party dependencies

EEGLINK R2026a is designed as an integration layer around established EEG and network-analysis software.

| Dependency | Main role in EEGLINK R2026a | Distribution model |
|---|---|---|
| EEGLAB | EEG structures, preprocessing ecosystem, ICA-related workflows | User-managed |
| firfilt | FIR filtering support in EEGLAB workflow | EEGLAB plugin |
| ICLabel | ICA component classification | EEGLAB plugin |
| FieldTrip | Forward/inverse/source-modeling operations | User-managed |
| BCT | Selected graph-theoretical measures | Small optional dependency under `external/` |
| NBS | Edge-wise group inference | Small optional dependency under `external/` |
| Microstate EEGLAB toolbox | Segmentation methods used by dynamic/microstate workflows | Small optional dependency under `external/` |
| BrainNet Viewer | Optional legacy group/network visualization | User-managed / optional |

Third-party software remains subject to its original license and citation requirements. EEGLINK does not claim authorship of third-party algorithms.
