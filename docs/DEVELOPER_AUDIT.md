# EEGLINK R2026a compatibility audit (initial pass)

This package was inspected as a legacy GUIDE/Java MATLAB application.

## Fixed in this revision

1. **Automatic path initialization**
   - Added `eeglink_setup.m`.
   - The splash GUI now automatically adds `forms/` and `functions/` (recursively) to the MATLAB path.
   - This resolves the reported `Unrecognized function or variable 'eegnet_main'` error when the repository root alone is on the path.

2. **Legacy relative-resource compatibility**
   - The original code contains hundreds of references such as `Icons/...`, `img/...`, `data/...`, and `external/...`.
   - The setup function makes the EEGLINK root the working directory at startup, matching the assumptions of the existing code while larger path refactoring is pending.
   - The splash image itself now uses an absolute path derived from the repository root.

3. **Direct `eegnet_main` launch**
   - `forms/eegnet_main.m` initializes EEGLINK when launched directly.

4. **R2026a JavaFrame resilience**
   - The splash-to-main transition contains undocumented `JavaFrame` menu customization.
   - This is now optional/guarded: if MATLAB R2026a rejects that Java customization, the main GUI remains open and EEGLINK reports a warning instead of failing the callback.

## Missing from the supplied ZIP

The code explicitly references resources that are not present in this ZIP:

- `external/eeglab13_1_1b`
- `external/brainstorm_190619`
- `external/automagic-master`
- `external/NBS1.2`
- `external/BrainNetViewer_20181219`
- `data/` (including inverse/source-reconstruction resources)

`eeglink_setup` now warns about these at startup. Their absence is a packaging/dependency issue, not a MATLAB-path bug. Any module using them cannot be fully runtime-tested from this ZIP alone.

## Important remaining modernization work

- `visualize_network.m` uses `javacomponent` / Swing sliders.
- `functions/findjobj` relies heavily on undocumented Java and old MATLAB internals.
- A large number of resource references are still relative paths; startup compatibility handles them, but they should eventually be converted to root-relative `fullfile(...)` calls.
- Source reconstruction and several import/preprocessing/group-analysis paths depend on the missing external packages/data listed above.
- The GUI is GUIDE-based. GUIDE-generated figures can still be maintained as legacy code, but a complete migration to App Designer would be a separate redesign rather than a safe bug-fix pass.

## Recommended first test in MATLAB R2026a

From the EEGLINK root folder:

```matlab
clear functions
rehash
which eegLink -all
which eegnet_main -all
eegLink
```

Expected behavior: the splash opens; pressing **Start** opens the main GUI. Missing external packages may generate the new dependency warning, but should not block this startup test.
