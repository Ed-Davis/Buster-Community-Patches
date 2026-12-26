# Buster / Pure Data

**Buster (formerly Sonic Buster)** by Ed Davis / Skootaman. This is an editable community starter for studying, experimenting with and extending the Buster sound-design architecture. Open-source project code is MIT-licensed; see LICENSE. The patch is made exclusively with vanilla Pure Data objects, independently of the Mac plug-in's JUCE build.

## Getting started

1. Install [Pure Data](https://puredata.info/downloads/pure-data) if needed. Keep all seven `.pd` files together.
2. Open **Buster-Pure-Data.pd** in Pd. The patch does not enable DSP automatically. Keep your hardware volume low, click **DSP ON**, and slowly raise **MONITOR** from zero (capped at 0.25).
3. The built-in 110 Hz sine is the default demonstration input, at a conservative amplitude of 0.2. Adjust **FOLD** and **Blend A to B** to hear the two contrasting fold types. The controls are number boxes: click and drag or type a value while not in Edit Mode.
4. Set **ADC** to 1 to process your interface's live inputs 1 and 2, only after setting up monitoring safely. ADC = 0 selects the sine. Intermediate ADC values crossfade. Avoid routing an open microphone back into speakers.
5. **Odd = 1, Even = 0** is the unmodified folder output. Increase Even and reduce Odd for unusual octave or rectified tones. **A/B Head Tilt** adds symmetry bias.
6. Raise **Wag to Fold** for periodic LFO modulation. Try **Sniff to Fold** for level-driven movement. Set **Fetch Hz** and carefully increase **FM Shape** or **FM Fold** to hear the oscillator modulate the folders. A simplified Dog Gate suppresses FM Shape when the input is silent.
7. **Bite** sets drive, **Chew Mix** blends its soft-saturated effect, **Groom Hz** sets the low-pass cutoff. Use **Wet Mix** and **Output** to taste. **Leash** stays on; it is a rounded clipper, not the Output gain. Lower MONITOR or click DSP OFF to stop playback. RESET restores the starting controls and mutes monitoring again.

## Map of the signal processing

```
Sine demo / stereo ADC (1,2)
          |
          +------ dry -----------------------------------------------+
          |                                                          |
          +-- Sniff envelope                                         |
              + Wag LFO / FM oscillator                              |
          |                                                          |
          +-- Toy A: 5 parallel cells ---+                           |
          |   Head Tilt and Odd/Even     |                           |
          +-- Toy B: 6 serial stages ----+--> Blend / B Roll Over    |
              Head Tilt and Odd/Even                |                 |
                                           Chewer / Bite             |
                                           DC block / Groom LP       |
                                                    |                 |
                                              Wet/Dry Mix <-----------+
                                                    |
                                              Output + Leash
                                                    |
                                              Monitor (default zero)
                                                    |
                                                 DAC L/R
```

- **Buster-Pure-Data.pd**: front panel and safe stereo signal routing. Two instances of the processing core share control values.
- **buster-core~.pd**: mono DSP chain and Wag, Sniff and oscillator FM routing.
- **buster-parallel~.pd**, **buster-serial~.pd**: paired parallel and serial Buster fold shapes.
- **buster-split~.pd**: odd/even decomposition of a selectable folder abstraction; implements the Buster identity with independent odd/even coefficients.
- **buster-knee~.pd**: source rounded-shoulder clipper used by the serial folder and the separate Leash output limiter.
- **buster-init.pd**: reset and safe initial parameter values.

## Notes for contributors

Use `[buster-core~ namespace]` in your own patch for a mono signal in/out. Send parameters to `namespace-fold`, `namespace-afold`, `namespace-bfold`, `namespace-head-a`, `namespace-head-b`, `namespace-blend`, `namespace-roll`, `namespace-odd`, `namespace-even`, `namespace-bite`, `namespace-chew-mix`, `namespace-cutoff`, `namespace-mix`, `namespace-output`, `namespace-wag-rate`, `namespace-wag-depth`, `namespace-sniff-depth`, `namespace-fm-rate`, `namespace-fm-shape` and `namespace-fm-fold`. Numeric ranges and defaults are visible in the main panel; the core also clips parameters internally. In the example panel, `[buster-init]` resets the controls and updates their GUI displays; if you build your own controller, send the desired defaults directly to all the listed parameter buses. Signals are smoothed for most parameter changes. Start Output low and provide your own final monitor mute.

Adapted mathematical material: Ed Davis's Buster MIT source, `src/Shapers.h` (parallelFold, serialFold, kneeClip, sat, foldEvenOdd) and `src/Buster.cpp` (gain, folder blending, FM shape/fold destinations, modulation, output). The parallel-fold constants in the original were based on Esqueda, Pöntynen, Välimäki and Parker, *Virtual Analog Buchla 259 Wavefolder*, DAFx 2017. This is not an official Buchla or Intellijel product.

The parallel and serial folding curves, the odd/even decomposition and the soft distortion/Leash mathematical curves are deliberate ports. This patch omits other folder shapes, Chewer modes and order switching, oversampling, feedback/echo, Auto Heel, Guard Lows, stereo spread control, Coat Shine, Nose Wetness, note-tracked FM, FM Pitch and tempo sync. Sniff uses a simplified envelope follower; Wag/Sniff are routed only to Fold. Groom is a one-pole low pass, not the plug-in's resonant multimode filter. Output uses a linear gain rather than the plug-in's dB control; Roll Over is a smoothly interpolated polarity reversal. It is a learning patch, not a replacement for or a claim of bit-for-bit equivalence to the Buster plug-in. High folds may alias at the host sample rate.

## Verification

Checked headlessly in Pd 0.55.2 on Linux: the top-level patch and its seven files loaded with no object-creation or connection errors. A DSP smoke test with an original sine and active fold, modulation and distortion produced a finite wet RMS (92.06 Pd dB) and correct bypassed dry RMS (83.01 Pd dB for amplitude 0.2). Spot-checked the parallel, serial and Leash curves at fixed inputs against an independent numerical reference of the source equations; all agreed within 0.00005. GUI appearance and live hardware audio were not tested.

Project and free plug-in downloads: https://skootaman.uk/apps/buster/
