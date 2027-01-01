# PLL noise analysis: `tt_1p80_3p30_27C_nw27_kw410_nz1_c6p`

- Date 2027-01-01 12:42, git commit 14b2238+local changes in xschem/
- Corner tt, DVDD 1.80 V, AVDD 3.30 V, T 27.00 C, nw 27.00, kw 410.00, mode frac, noise nz 1.00
- Run status: VALID (simulated 40.00 of 40.00 us), analysis window 15.00-40.00 us, 249 reference cycles

> **Warnings**
> - The fractional spur (1.001 MHz) is inside the averaging band of the 1 MHz phase noise value, so that value includes the spur.

| Metric | Value | Unit | Spec typ | Spec limits | Status |
|---|---:|---|---:|---|---|
| Output frequency | 601.002 | MHz |  |  | info |
| Division ratio N measured | 60.100 |  |  |  | info |
| Division ratio N expected | 60.100 |  |  |  | info |
| Frequency error vs N expected | 1.179 | ppm |  |  | info |
| Frequency resolution (design, fref/4096) | 2.441 | kHz |  |  | design value |
| Lock time (to +-0.1 %) | 5.133 | us | 6 | 20 | PASS |
| Phase noise at 100 kHz | n/a | dBc/Hz |  |  | n/a |
| Phase noise at 1 MHz | -60.923 | dBc/Hz | -80 | -70 | **FAIL** |
| Phase noise at 10 MHz | -87.912 | dBc/Hz |  |  | info |
| RMS jitter, integrated | 438.920 | ps | 50 | 100 | **FAIL** |
| TIE jitter rms | 466.029 | ps |  |  | info |
| TIE jitter peak-peak | 2609.800 | ps |  |  | info |
| Period jitter rms | 11.992 | ps |  |  | info |
| Cycle-to-cycle jitter rms | 8.220 | ps |  |  | info |
| Reference spur (phase spectrum) | n/a | dBc |  |  | n/a |
| Reference spur (output spectrum) | -14.436 | dBc |  |  | info |
| Fractional spur at K/4096*fref offset | -11.809 | dBc |  |  | info |
| Fractional spur offset | 1.001 | MHz |  |  | info |
| Largest spur (phase spectrum) | -36.183 | dBc |  |  | info |
| Largest spur offset | 10.000 | MHz |  |  | info |
| Eye width | -1479.909 | ps |  |  | info |
| Eye width (of half period) | -177.886 | % |  |  | info |
| Eye height | -1.914 | V |  |  | info |
| Duty cycle | 49.605 | % | 50 | 40 .. 60 | PASS |
| Rise time 10-90 % | 63.252 | ps |  |  | info |
| Fall time 90-10 % | 58.764 | ps |  |  | info |
| Static phase offset (fb - ref) | 298.213 | ps |  |  | info |
| UP pulse width (locked) | 1372.325 | ps |  |  | info |
| DOWN pulse width (locked) | 1055.480 | ps |  |  | info |
| DIV_ctrl[1:0] in window | toggling |  |  |  | info |
| DIV_ctrl toggles in window | 614.000 |  |  |  | info |
| Vctrl average | 1.773 | V |  |  | info |
| Vctrl ripple peak-peak | 62.965 | mV |  |  | info |
| Power, i(v19) x DVDD | 0.537 | mW |  |  | info |
| Power, i(v20) x AVDD | 5.724 | mW |  |  | info |
| Power, i(vpwr) x DVDD (std cells) | 0.234 | mW |  |  | info |
| Power total | 6.495 | mW | 7 | 10 | PASS |

Spurs (peak search in phase spectrum, peaks > 12 dB above the local floor): 10.000 MHz -36.2 dBc; 20.000 MHz -45.6 dBc

Method and limits: see `docs/NOISE_ANALYSIS.md`. Injected noise levels come from the COMMANDS block and are valid only for the corner they were calculated for.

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
