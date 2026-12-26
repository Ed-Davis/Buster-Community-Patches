# Buster / Max-MSP sound-design study
**Ed Davis (Skootaman), 26 December 2026** · MIT · for Cycling '74 Max 8.6.4 or later with standard Gen.

Buster is a free plug-in and a collaborative sound-design project. This self-contained stereo Max patch is a small, inspectable implementation of the plug-in's main signal-processing ideas, for experimenting and contributing new ideas. It is not an identical port or a preset converter.

## Start safely

1. Open `Buster-MSP-Study.maxpat` in Max. It uses ordinary MSP objects and three **embedded** `gen~` patchers. No third-party external or additional Max file is needed.
2. Leave external speakers/headphones low. The **Source** menu is Off at launch; select **Demo: 110 Hz sine**. The test tone is a plain sine, not a music sample.
3. Click the speaker `ezdac~` to switch DSP on. The separate Monitor toggle still starts off. Enable it deliberately. The initial Output gain is −12 dB, with an always-on Leash soft limiter.
4. For real sound, mute Monitor first, select **Live ADC 1 / 2**, then unmute carefully. Use headphones or a line source to avoid microphone/speaker feedback. Click Monitor off before changing sources or discrete shapes/modes.

## How the patch is built

```
Stereo input ───┬──────────> WAG/SNIFF: LFO + envelope ─────────┐
                │                                              v
                ├──────────> TOYS: dual folders -> TREATS -> CHEWER
                │                          │                   │
                │                          └───────────────────┘
                │                                      wet
                └────────────────────── dry ───────────────┐
                                                           v
                             GROOM/DC removal -> mix -> Output -> Leash
                                                                    │
                                              separate ramped monitor mute -> ears
```

Unlock the patcher and double-click any of the three `gen~` objects to inspect its internal codebox and signal connections. Each one has a clear role. Parameter messages on the leftmost inlet are explicit, so you can replace the modulation sources, add control-rate patch cords or adapt an individual stage.

### Toys / Treats
* Folder A defaults to Buster's five-cell parallel curve, B to its six-stage serial curve. Their exact curve constants and rounded stage shoulders come from Buster's `src/Shapers.h`. Folder gain follows (10^Fold), up to 10×, with per-folder trims. Head Tilt biases each curve and its silent output is subtracted.
* Toy A/B choices 0–6: **Parallel, Serial, Triangle, Sine, Crest, Octave, Dry feed**; Dry feed bypasses that folder.
* **Blend** interpolates between A and B; **Roll Over** inverts B. Odd/Even use Buster's actual odd/even decomposition of the active curve, rather than EQ bands. Treats 2–5 add the corresponding Chebyshev polynomial on a shared peak-normalised input. All amounts start low or zero.
* Suggested experiment: isolate Toy A, select Sine, compare minimum and maximum Fold, then lower Odd to 0 and raise Even to 1. This is particularly clear with the built-in sine source.

### Wag / Sniff / FM
* Wag is a free-running sine LFO (0.05–15 Hz); Sniff is a shared stereo peak-envelope follower with separate attack/release. Patchable bipolar Wag and unipolar Sniff outputs feed the core.
* Separate signed depths move Fold and/or Blend. Use small depths to begin with.
* FM is the internal oscillator source with independent Shape (additive folder-input modulation), Fold (gain modulation) and Blend destinations. Its frequency is in Hz. Shape follows Buster's signal-presence gating so silence doesn't become a standing tone. No tracking, MIDI/Howl tuning or pitch-delay FM here.

### Chewer / Groom / Leash
* Soft, Hard Clip and Fuzz reuse Buster's actual static distortion formulas, with Bite drive (10^{1.7 Bite}) and wet amount.
* Chew order supports **Before / After / Beside**; compare these arrangements to hear the interaction with folding.
* Groom is a deliberately simple stable stereo state-variable filter (off, LP, BP, HP), plus DC removal. The dry/wet Mix and separate output dB gain are after it.
* Leash reuses the original rounded limiter transfer curve: linear below 0.8 (about −2 dBFS), progressively rounding to a full-scale ceiling. This limiter is always enabled in the study. The separate monitor gate ramps in and out over 40 ms.

### Scope, not parity
The study is stereo, with simplified shared modulation and peak/gating. It runs at the host sample rate; the plug-in's high-quality oversampler, more aggressive shapes, remaining Chew types, per-channel spread, feedback/Bark/Echo, Auto Heel, Guard Lows, Pant, Coat Shine, Nose Wetness, host-tempo sync and other advanced features are not included. Bright/strongly folded signals can alias more than the plug-in. Discrete shape and mode switches are best made while muted. This project is for learning and prototyping, not a substitute for the finished plug-in.

## Verification
* Structurally validated the JSON, 3 embedded Gen patchers, all cable endpoints, and all 35 parameter-control bindings.
* The delivered GenExpr numeric formulas were translated mechanically to C++ for a reference check against Buster's original `Shapers.h` (40,001 sampled values across the transfer functions). Largest absolute difference was 0.000028, from the study's standard sine rather than the original polynomial approximation.
* The translated signal flow passed 300 randomized parameter sets / 900,000 stereo samples at 44.1, 48 and 96 kHz with finite samples and Leash bounded at ±1. A 110 Hz demo generated a non-zero signal at the default settings; a fresh silent input stayed silent with maximum FM.
* Offline numerical validation is not a Max runtime compilation or listening test. Open in Max with DSP and Monitor initially off, inspect the Max console, and try the low-volume demo above.

## Source / licence
Original design and DSP curves: Ed Davis, Buster (formerly Sonic Buster), `src/Shapers.h`, `src/Buster.cpp`, copyright © 2026 Ed Davis (MIT). The parallel curve uses the documented Buchla-style reference cited in Buster's README: Esqueda, Pöntynen, Välimäki and Parker, “Virtual Analog Buchla 259 Wavefolder,” DAFx 2017. The patch and adaptation are offered with the same MIT notice, in `LICENSE.txt`. JUCE is not included or required by these standalone Max files. Max/Gen licensing is separate.
