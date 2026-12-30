# PLL noise analysis: `tt_1p80_3p30_27C_nw27_kw0_nz1`

- Date 2026-12-29 17:38, git commit 5b6d6f7+local changes in xschem/
- Corner tt, DVDD 1.80 V, AVDD 3.30 V, T 27.00 C, nw 27.00, kw 0.00, mode int, noise nz 1.00
- Run status: VALID (simulated 40.00 of 40.00 us), analysis window 15.00-40.00 us, 249 reference cycles

> **Warnings**
> - Frequency leaves the 0.1 % band inside the analysis window (at 39.02 us): lock time or window is not valid.

| Metric | Value | Unit | Spec typ | Spec limits | Status |
|---|---:|---|---:|---|---|
| Output frequency | 600.000 | MHz |  |  | info |
| Division ratio N measured | 60.000 |  |  |  | info |
| Division ratio N expected | 60.000 |  |  |  | info |
| Frequency error vs N expected | -0.176 | ppm |  |  | info |
| Frequency resolution (design, fref/4096) | 2.441 | kHz |  |  | design value |
| Lock time (to +-0.1 %) | 39.020 | us | 6 | 20 | **FAIL** |
| Phase noise at 100 kHz | n/a | dBc/Hz |  |  | n/a |
| Phase noise at 1 MHz | -72.448 | dBc/Hz | -80 | -70 | PASS |
| Phase noise at 10 MHz | -97.263 | dBc/Hz |  |  | info |
| RMS jitter, integrated | 98.659 | ps | 50 | 100 | PASS |
| TIE jitter rms | 95.042 | ps |  |  | info |
| TIE jitter peak-peak | 511.930 | ps |  |  | info |
| Period jitter rms | 6.107 | ps |  |  | info |
| Cycle-to-cycle jitter rms | 7.862 | ps |  |  | info |
| Reference spur (phase spectrum) | -34.103 | dBc |  |  | info |
| Reference spur (output spectrum) | -34.721 | dBc |  |  | info |
| Largest spur (phase spectrum) | -34.103 | dBc |  |  | info |
| Largest spur offset | 10.000 | MHz |  |  | info |
| Eye width | 316.009 | ps |  |  | info |
| Eye width (of half period) | 37.921 | % |  |  | info |
| Eye height | 1.781 | V |  |  | info |
| Duty cycle | 49.674 | % | 50 | 40 .. 60 | PASS |
| Rise time 10-90 % | 61.939 | ps |  |  | info |
| Fall time 90-10 % | 58.089 | ps |  |  | info |
| Static phase offset (fb - ref) | 248.833 | ps |  |  | info |
| UP pulse width (locked) | 1173.011 | ps |  |  | info |
| DOWN pulse width (locked) | 766.185 | ps |  |  | info |
| DIV_ctrl[1:0] in window | 01 |  |  |  | info |
| DIV_ctrl toggles in window | 0.000 |  |  |  | info |
| Vctrl average | 1.771 | V |  |  | info |
| Vctrl ripple peak-peak | 12.273 | mV |  |  | info |
| Power, i(v19) x DVDD | 0.452 | mW |  |  | info |
| Power, i(v20) x AVDD | 5.723 | mW |  |  | info |
| Power, i(vpwr) x DVDD (std cells) | 0.228 | mW |  |  | info |
| Power total | 6.403 | mW | 7 | 10 | PASS |

Spurs (coherent FFT of phase over 250 reference cycles): 10.000 MHz -34.1 dBc; 20.000 MHz -44.3 dBc; 30.000 MHz -52.1 dBc

Method and limits: see `docs/NOISE_ANALYSIS.md`. Injected noise levels are placeholders until calibrated (NOT VERIFIED).

## Waveforms
![Waveforms](waveforms.png)

## Lock
![Lock](lock.png)

## Phase noise
![Phase noise](phase_noise.png)

## Jitter
![Jitter](jitter.png)

## Eye diagram
![Eye diagram](eye.png)

## Spectrum
![Spectrum](spectrum.png)
