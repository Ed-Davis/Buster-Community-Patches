# Buster community patch studies — 1.0

Ed Davis / Skootaman · 26 December 2026

Buster is both a free plug-in and a collaborative sound-design project. These two editable studies translate key parts of the original MIT-licensed DSP design into standalone patching environments. They are intended as starting points for experimentation and contributions, not full replacements for the Mac/MPC plug-in.

## Start here

- **Pure Data:** open `pure-data/Buster-Pure-Data.pd` in vanilla Pd. Keep all seven `.pd` files together. See `pure-data/README.md` for the modular signal flow, controls, and tests.
- **Max/MSP:** open `max-msp/Buster-MSP-Study.maxpat` in Max 8.6.4 or later with Gen. It contains three editable embedded Gen patchers; see `max-msp/README.md` for controls and tests.

Both start with muted monitoring and require you to turn DSP on deliberately. Set your hardware volume low. Use the built-in simple sine demonstration or a suitable line-level source. Avoid acoustic feedback.

## Contribute

I'd love to hear what you make with Buster and welcome ideas, patches, bug reports, and improvements. Please open an issue with your Pd/Max version, platform and reproducible steps; share original patches or demonstrations that you have permission to distribute. Pull requests are welcome for additional fold shapes, modulation destinations, anti-aliasing, accessibility and documentation. Keep the monitor muted at startup, preserve the source licence, explain how a change was tested, and distinguish experiments from full plug-in parity.

The studies were developed with AI assistance from Ed Davis's original DSP design and reviewed with the checks described below. Please report any reproducible issues. [Free full plug-in and project information](https://skootaman.uk/apps/buster/#community).

## Verification

Pure Data was opened and its DSP tested in Pd 0.55.2. Wavefolder and limiter checks agreed with the original source equations. The Max patch passed JSON topology and parameter-binding checks, and offline numerical comparisons including 900,000 randomized stereo samples. Native Max compilation/opening and live audio remain unverified; the attempted native open timed out. Treat the Max patch as an experimental starter and check the Max console before enabling DSP.

These are public, MIT-licensed community development studies. Original copyright © 2026 Ed Davis, MIT; licence notices are included in both folders. No JUCE dependency is required for either standalone patch. Max/Gen has its own licence.
