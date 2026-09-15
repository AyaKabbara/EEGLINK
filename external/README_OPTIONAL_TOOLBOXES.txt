EEGLINK optional small toolboxes
================================

Expected permanent locations:
  external/Microstate-EEGlab-toolbox/MST1.0
  external/BCT
  external/NBS1.2

Run once from MATLAB:
  eeglink_install_optional_toolboxes

EEGLINK will download/install the missing small toolbox into the matching
external folder when permitted. Large dependencies are intentionally kept
outside EEGLINK and are selected by path:
  - EEGLAB (+ firfilt + ICLabel plugins)
  - FieldTrip
  - BrainNet Viewer
