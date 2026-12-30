# PLL noise analysis (fractional_pll_top_tb_noise)

Updated 2026-12-30. Pre-layout simulation, SKY130, xschem + ngspice.

## How to run

```bash
cd /foss/designs/sky130_AMS_ip__fractional_N_pll
scripts/run_noise.sh nz=0 tstop=15u tstart=10u tag=lock_check_nz0 --bg   # lock check, noise off
scripts/run_noise.sh nz=1 tstop=40u tstart=15u --bg                      # noise run (TT, nw=27, kw=0)
tail -f sim/noise/tt_1p80_3p30_27C_nw27_kw0_nz1/run.log                  # watch the noise run
scripts/run_noise.sh post tag=<run name>                                 # analysis again, no new simulation
```

Other examples (calculate the noise levels again before you use the noise result of another corner):

```bash
scripts/run_noise.sh corner=ss dvdd=1.62 avdd=3.0 temp=-40 tstop=40u tstart=15u --bg
scripts/run_noise.sh corner=ff dvdd=1.98 avdd=3.6 temp=110 tstop=40u tstart=15u --bg
scripts/run_noise.sh kw=1024 tstop=40u tstart=15u --bg     # fractional mode
scripts/run_noise.sh src=gui tstop=40u tstart=15u --bg     # use the netlist from the xschem Netlist button
```

Always give `tstop` and `tstart` on the command line. The script values replace the ones in the COMMANDS block.
One simulated microsecond takes about 12 to 15 minutes, so a 40 us run takes many hours.

| Key | Meaning |
|---|---|
| corner | process corner on the sky130 `.lib` line (default tt) |
| dvdd / avdd | digital / analog supply [V] (default 1.8 / 3.3) |
| temp | temperature [C] (default 27) |
| nw | integer word, N = 33 + nw, nw = 0 to 30 (default 27, N = 60) |
| kw | fractional word K. kw=0 is integer mode, kw>0 is fractional mode, N = 33 + nw + kw/4096 |
| force | keep 0: the SDM drives DIV_ctrl. Use 1 only if the SDM is removed from the netlist |
| nz | 1 = injected noise on, 0 = off |
| tstop / tstart | simulation end / start of the analysis window. The simulation always starts at 0 |
| opt | extra `.option`, for example `opt=method=gear` if ngspice aborts |
| tag | name of the run folder (made from the settings if not given) |

The testbench block is in `xschem/fractional_pll_top_tb_noise.sch`. `docs/noise_tb_COMMANDS.txt` is a text copy.

## Where the files go

| Folder | Content | In git |
|---|---|---|
| `sim/noise/<run>/` | netlist, large raw file, logs | no |
| `results/noise/<run>/` | `summary.md`, `results.txt`, `metrics.csv`, `metrics.json`, 6 plots, `netlist.spice`, end of the ngspice log | yes |
| `results/noise/README.md` | table of all runs, made by `scripts/noise_index.py` | yes, if added |

To see the waveforms in xschem, load `sim/noise/<run>/fractional_pll_top_tb_noise.raw`, for example with a launcher symbol
(`devices/launcher.sym`): `tclcommand="xschem raw_read <full path of the raw file> tran"`

`netlist.spice` in the result folder is the exact netlist that was simulated.

## Noise sources

ngspice has no transistor noise in a transient run. White noise current sources (`trnoise`) are added in the
COMMANDS block. A new random value is used every `nt` = 100 ps, with sigma = density / sqrt(2*nt).

| Source | Node | Level | Where the level comes from |
|---|---|---|---|
| Ivn1, Ivn2, Ivn3: VCO ring | x1.x6.a, x1.x6.b, out | gm_tot = 110 uS, about 1.35 pA/sqrt(Hz) each | `.noise` at 24 points of one VCO cycle, average 108 uS |
| Ibpn: VCO bias | x1.x6.vbp | 3.98 pA/sqrt(Hz) | `.noise` at 1 MHz |
| Ibnn: VCO bias | x1.x6.vbn | 4.11 pA/sqrt(Hz) | `.noise` at 1 MHz |
| Icpn: charge pump | v_control | 0.97 pA/sqrt(Hz) | `.noise` at 1 MHz, weighted with the UP / DOWN on-time |
| Irlf: loop filter resistor | v_control, x1.x5.net1 | thermal noise of 20.3 kohm | `.op` resistance |

These levels are for TT, 27 C, 1.8 V / 3.3 V, nw=27 only. Calculate them again for another corner or
frequency, or after a change in the VCO, charge pump or loop filter.

## Result (TT, 27 C, 1.8 V / 3.3 V, nw=27, kw=0)

Run `tt_1p80_3p30_27C_nw27_kw0_nz1`: 40 us simulated, analysis window 15 to 40 us (250 reference cycles,
about 15,000 output cycles). In this run the SDM was clocked by `vin_osc` (divider output).

| Result | Value | Target |
|---|---|---|
| N | 60.000 | 60 |
| Phase noise at 1 MHz | -72.4 dBc/Hz | -80 typ, -70 max |
| Phase noise at 10 MHz | -97.3 dBc/Hz | |
| RMS jitter, integrated | 98.7 ps | 50 typ, 100 max |
| TIE jitter rms / peak-peak | 95.0 / 511.9 ps | |
| Period / cycle-to-cycle jitter rms | 6.1 / 7.9 ps | |
| Reference spur (10 MHz) | -34.1 dBc | |
| Eye width / height | 316 ps / 1.78 V | |
| Duty cycle | 49.7 % | 40 to 60 % |
| Static phase offset | 249 ps | |
| Control voltage average / ripple | 1.771 V / 12.3 mV | |
| Power | 6.40 mW | 7 typ, 10 max |

The phase noise at 1 MHz and the jitter pass the maximum limits with a small margin. They miss the typical targets.

**Lock time:** the report of this run shows 39.02 us and FAIL. This is most likely false. The added noise moves the
short-term frequency out of the 0.1 % limit after lock. The noise-off run gave 4.6 us. That run was made before
the SDM clock was changed from `vin_ref` to `vin_osc`.

## How each result is measured

| Result | Method |
|---|---|
| Output frequency, N | Straight-line fit of the `dvout` rising edges at DVDD/2 |
| Lock time | Frequency averaged over 2 reference cycles (32 in fractional mode). Time after which it stays within +-0.1 % |
| Phase noise | Edge time error (TIE) changed to phase, then Welch PSD: 3 overlapping blocks of about 7,500 cycles, 80 kHz bins. L(f) = S_phi/2, averaged from f/1.5 to 1.5*f |
| RMS jitter | Phase noise integrated from 160 kHz to 10 MHz |
| TIE, period, cycle-to-cycle jitter | From the output edge times |
| Reference spur | FFT of the phase over whole reference cycles (integer mode) |
| Fractional spur | Level at the (K/4096)*fref offset and a search for peaks 12 dB above the local floor |
| Eye diagram | Up to 1500 output cycles overlaid on the ideal clock. Width at DVDD/2, height at the centre of each half period |
| Duty cycle | High time / period at DVDD/2 |
| Static phase offset | `vin_osc` edge minus `vin_ref` edge |
| Power | Average supply currents of V19, V20 and Vpwr times their supply voltage |

Status in the reports: PASS / FAIL against the maximum limits (lock 20 us, phase noise at 1 MHz -70 dBc/Hz, jitter 100 ps,
duty cycle 40 to 60 %, power 10 mW). `info` means no target. `NOT VALID` means the run aborted or the window is
shorter than 20 us.

## Limits

- Included: VCO, charge pump and loop filter noise. Not included: PFD, divider, level shifter and reference clock noise.
- VCO ring noise is thermal only. Its flicker noise is not included.
- Bias and charge pump noise use their 1 MHz level at all frequencies.
- For these reasons the real phase noise and jitter can be higher than the values above.
- Phase noise at 100 kHz is not available, because a 25 us window is too short.
- With only 3 averages, the phase noise values have some random scatter.
- An earlier run stopped at 27.26 us ("timestep too small"). With `tdel=5.037n` in place of 5n, the full 40 us run finished.
- The method was not compared with another simulator or with silicon.
- Fractional mode and other corners have no noise result yet.
- `summary.md` has an automatic line that calls the noise levels "placeholders". For this run the levels in the
  table above were used.
