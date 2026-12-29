# Programmable Fractional-N PLL Clock Synthesizer (320–600 MHz) in SKY130

**IP Block:** Fractional-N Phase-Locked Loop (PLL) Clock Synthesizer

## 1. Summary and About IP

We propose a programmable fractional-N phase-locked loop (PLL) clock synthesizer in SKY130. From a 10 MHz reference clock, it generates a digitally selectable output from 320 to 600 MHz with a frequency resolution of 2.44 kHz (10 MHz / 2¹²).

The loop consists of a PFD based on a modified TSPC flip-flop, a two-stage OTA-based charge pump, a loop filter, a ring-oscillator VCO, a Vaucher multi-modulus divider, and a 12-bit MASH 1-1 delta-sigma modulator that sets the fractional division ratio.

The block is intended as a reusable clock source for SoCs, providing a wide range of clock frequencies from a single reference without an external PLL. The VCO and charge pump operate from the 3.3 V analog supply, and the remaining blocks from the 1.8 V digital supply.

The main sub-blocks have been simulated pre-layout, and the remaining work is integration, sizing, and layout. The design will be verified post-layout across process, voltage and temperature corners, up to 110 °C, using open-source tools, and all sources will be released under Apache-2.0.

## 2. Functional Description

The proposed IP block is a programmable fractional-N PLL clock synthesizer in SKY130. The following diagram represents the block-level architecture.

### Figure 1: Block Diagram for the IP Block

```mermaid
flowchart LR
    REF[REF_CLK] --> PFD[PFD<br/>Modified TSPC]
    PFD --> LS1[Level shifter<br/>1.8 V to 3.3 V]
    LS1 --> CP[Charge pump<br/>Two-stage OTA]
    CP --> LF[Loop filter<br/>Passive RC]
    LF --> VCO[Ring VCO]
    VCO --> LS2[Level shifter<br/>3.3 V to 1.8 V]
    LS2 --> OUT[CLK_OUT]
    LS2 --> DIV[Vaucher divider<br/>Multi-modulus]
    DIV -->|Feedback clock| PFD
    K["K[11:0]"] --> DSM[MASH 1-1 DSM<br/>12-bit]
    DSM --> MOD[Modulus controller<br/>Ripple-carry adder]
    N["N[4:0]"] --> MOD
    MOD --> DIV
```

### Table 1: Functional Blocks for IP

| Block | Supply | Description |
|---|---:|---|
| PFD | 1.8 V | Phase-frequency detector built from modified TSPC D flip-flops with reset. The dead zone in pre-layout simulation is about 2.1 degrees. |
| Charge pump | 3.3 V | Two-stage OTA-based charge pump driven by the UP/DOWN signals of the PFD to store charge in the loop filter. It uses an external bias current. |
| Loop filter | 3.3 V | Passive RC filter: series resistor and capacitor with a shunt capacitor. |
| Ring VCO | 3.3 V | Ring-oscillator VCO covering 320 to 600 MHz, tuned by the control voltage and external bias current. |
| Level shifters | 1.8 V to 3.3 V | Translate the PFD outputs to the 3.3 V domain, so the charge-pump switches turn on and off fully. |
| Level shifter | 3.3 V to 1.8 V | Translate the VCO output to the 1.8 V domain for the divider and output to CLK_OUT. |
| Vaucher divider | 1.8 V | Cascade of divider cells built from a modified modular TSPC structure. The division ratio is set by the integer word and the modulator output. |
| Modulus controller | 1.8 V | Ripple-carry adder that combines the 2-bit output of the delta-sigma modulator with the integer word to form the divider control. |
| MASH 1-1 DSM | 1.8 V | Two cascaded first-order stages with 12-bit accumulators built from 1-bit full-adder cells. A MASH 1-1 was chosen instead of a 1-1-1 to save area. |

## 3. List of I/O

| Signal | Supply | Width | Pad / Type | Description |
|---|---:|---:|---|---|
| VDDA, VSSA | 3.3 V | 1 | Supply | Analog supply and ground (VCO, charge pump, loop filter). |
| VDDD, VSSD | 1.8 V | 1 | Supply | Digital supply and ground (PFD, divider, modulator, control). |
| IREF_VCO | 3.3 V | 1 | Bias | External bandgap-referenced current of 5 µA that biases the VCO. |
| IREF_CP | 3.3 V | 1 | Bias | External bandgap-referenced current of 20 µA that biases the charge pump. |
| REF_CLK | 1.8 V | 1 | Dedicated pad | 10 MHz reference clock. |
| CLK_OUT | 1.8 V | 1 | Dedicated pad | Synthesized clock, 320 to 600 MHz, buffered CMOS output. |
| N[4:0] | 1.8 V | 5 | Digital input | Integer division word (32 to 63 supported, 32 to 60 specified). |
| K[11:0] | 1.8 V | 12 | Digital input | Fractional word, step 2.44 kHz. |
| FB_DIV | 1.8 V | 1 | Digital test | Divided feedback clock (nominally 10 MHz when locked). |
| DSM_OUT[1:0] | 1.8 V | 2 | Digital test | Modulator output code. |

## 4. Target Specification

| Parameter | Min | Typ | Max | Unit | Note |
|---|---:|---:|---:|---|---|
| Analog supply VDDA | 3.0 | 3.3 | 3.6 | V | For VCO, charge pump, loop filter |
| Digital supply VDDD | 1.62 | 1.8 | 1.98 | V | For PFD, divider, modulator, control |
| Temperature | -40 | 27 | 110 | °C | Commercial maximum of 110 °C |
| Reference frequency | — | 10 | — | MHz | Fixed reference |
| Output frequency | 320 | — | 600 | MHz | Programmable through N and K |
| Integer division ratio N | 32 | — | 60 | — | Hardware supports up to 63 |
| Fractional word K | 0 | — | 4095 | LSB | 12-bit |
| Frequency resolution | — | 2.44 | — | kHz | fref / 2¹² |
| Lock time | — | 6 | 20 | µs | After a change of N or K, or at power-up, to within ±0.1% of final frequency |
| Phase noise at 1 MHz offset | — | -80 | -70 | dBc/Hz | At 1 MHz offset, worst case over 320 to 600 MHz. Design target for the ring VCO |
| RMS jitter | — | 50 | 100 | ps | Integrated from 100 kHz to 10 MHz |
| Output duty cycle | 40 | 50 | 60 | % | On CLK_OUT |
| Output level | — | 1.8 | — | V | CMOS swing on CLK_OUT |
| Power at 600 MHz | — | 7 | 10 | mW | Locked state |

## 5. Verification Plan

### 5.1 Simulation

- **Corners:** Process (tt, ss, ff, sf, fs), VDDA 3.0 to 3.6 V, VDDD 1.62 to 1.98 V, temperature -40, 27 and 110 °C, pre-layout and post-layout.
- **Lock time:** At the ends and middle of the range (N = 32, about 46, 60) with several values of K.
- **Frequency resolution:** The average division ratio of the delta-sigma modulator and modulus controller is checked over 4096 reference cycles (one full accumulator period) for several values of K, including K = 1 and K = 4095, and must equal N + K/4096. The output frequency of the full loop is checked in a transient simulation for K steps of 64 LSB (156 kHz), averaged over at least 20 µs after lock.
- **Phase noise, jitter, and duty cycle:** CLK_OUT will be simulated and evaluated, with the integration range from 100 kHz to 10 MHz.
- **Sign-off:** DRC and LVS with open-source tools, on both the standalone block and the slot-wrapped layout.

### 5.2 Measurement on Silicon

| Test | Method |
|---|---|
| Lock and lock time | FB_DIV compared with REF_CLK on an oscilloscope, and CLK_OUT frequency settling, while stepping N and K. |
| Output frequency and range | Frequency counter or spectrum analyzer on CLK_OUT while sweeping N from 32 to 60 across supply and temperature. |
| Frequency resolution | Step K by 1 LSB and measure the output with a long gate time against the 10 MHz reference. |
| Phase noise and jitter | Spectrum or phase-noise analyzer on CLK_OUT, or oscilloscope jitter measurement, with the integration range from 100 kHz to 10 MHz. |
| Fractional spurs | Spectrum analyzer around the carrier for several K values. |
| Duty cycle | Oscilloscope on CLK_OUT. |
| Power at 600 MHz | Supply current on VDDA and VDDD while locked. |

---

*Note: The assistance of AI is taken in documentation as English is not the author's first language.*
