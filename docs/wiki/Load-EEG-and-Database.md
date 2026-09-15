# Load EEG & Database

EEGLINK organizes analyses around subjects and derived data objects in the persistent Database tree.

## Basic steps
1. Start EEGLINK with `eegLink`.
2. Create or select a subject.
3. Import the EEG recording using the supported loader.
4. Confirm sampling rate, channel information, and signal dimensions in the Information panel.
5. Select the EEG node in the Database tree to inspect the signal.

Derived objects remain attached to their parent branch so raw and preprocessed analyses can be distinguished.
