# Installation — EEGLINK R2026a

## 1. MATLAB

The current development and manuscript build targets **MATLAB R2026a on Windows**.

## 2. Download EEGLINK

Clone the repository or download the repository ZIP, then extract it to a local folder with write permission.

Avoid mixing several EEGLINK versions on the MATLAB path at the same time.

## 3. External toolboxes

Install the following separately and keep their folders outside EEGLINK if preferred:

- EEGLAB
- firfilt
- ICLabel
- FieldTrip

EEGLINK can request the toolbox path on first use and reuse the stored location later.

Small network-analysis dependencies are expected under the `external/` folder or can be configured through the provided preparation helpers:

- `external/BCT`
- `external/NBS1.2`
- `external/Microstate-EEGlab-toolbox`

The manuscript/pre-release package currently contains setup placeholders for these small third-party toolboxes. Their licenses and original source distributions must be preserved when they are added to a public tagged release.

## 4. Start EEGLINK

From the EEGLINK root folder:

```matlab
eegLink
```

The exact entry point is `eegLink`.

## 5. Clean-start procedure

If MATLAB has cached classes or paths from an older EEGLINK copy:

```matlab
close all force
clear classes
clear functions
rehash
rehash toolboxcache
cd('PATH_TO_CURRENT_EEGLINK')
eeglink_reset_session
eegLink
```

## 6. First-run check

Verify that:

- the EEGLINK main window opens;
- the database tree is visible;
- an EEG file can be imported;
- preprocessing can find EEGLAB and ICLabel;
- source reconstruction can find FieldTrip.

## 7. Release validation status

The single-subject pipeline has been exercised in the current manuscript build. Multi-subject, group-analysis, and clean-machine validation are being finalized before the public tagged release.
