#!/usr/bin/env python3
"""PLL noise analysis: jitter, phase noise, spurs, spectrum, eye diagram, lock time, power.

usage:
  python3 scripts/pll_noise_post.py RAW [--params run_params.txt] [--outdir DIR] [--tag NAME]
                                    [--log ngspice.log] [--meta key=value ...] [--tstart S] [--tend S]

RAW         ngspice raw file (binary or ascii) written by the noise testbench COMMANDS block
--params    run_params.txt written by the same COMMANDS block (default: next to RAW)
--outdir    folder for the results (default: next to RAW). Files written there:
              summary.md, results.txt, metrics.csv, metrics.json,
              waveforms.png, lock.png, phase_noise.png, jitter.png, eye.png, spectrum.png
Signals used: v(dvout) output clock, v(vin_ref) reference, v(vin_osc) divider output,
              v(v_control), v(x1.up_pfd), v(x1.down_pfd), supply currents i(v19), i(v20), i(vpwr).
"""
import argparse, datetime, json, os, re, subprocess, sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

trapz = getattr(np, "trapezoid", None) or np.trapz
FREF = 10e6
# target values from the Chipalooza proposal: (typ, min, max, unit)
SPEC = {
    "lock_time_us":           (6, None, 20, "us"),
    "pn_1MHz_dBcHz":          (-80, None, -70, "dBc/Hz"),
    "jitter_rms_int_ps":      (50, None, 100, "ps"),
    "duty_cycle_pct":         (50, 40, 60, "%"),
    "power_total_mW":         (7, None, 10, "mW"),
}
# supply current vectors -> which supply voltage they belong to (NOT VERIFIED: v19 = DVDD, v20 = AVDD)
SUPPLIES = (("v19", "dvdd"), ("v20", "avdd"), ("vpwr", "dvdd"))


# ------------------------------------------------------------------ input
def read_raw(path):
    b = open(path, "rb").read()
    ib, ia = b.find(b"Binary:\n"), b.find(b"Values:\n")
    i = ib if ib >= 0 else ia
    if i < 0:
        sys.exit("ERROR: %s is not an ngspice raw file" % path)
    h = b[:i].decode("latin1").splitlines()
    nv = int([l for l in h if l.startswith("No. Variables")][0].split(":")[1])
    npt = int([l for l in h if l.startswith("No. Points")][0].split(":")[1])
    if any(l.startswith("Flags") and "complex" in l for l in h):
        sys.exit("ERROR: complex raw file, expected a transient run")
    vi = h.index("Variables:")
    names = [h[vi + 1 + k].split()[1].lower() for k in range(nv)]
    if ib >= 0:
        raw = np.frombuffer(b[i + 8:], dtype="<f8")
        npt = min(npt, raw.size // nv)            # aborted runs can leave a short file
        a = raw[:nv * npt].reshape(npt, nv)
    else:
        tok = b[i + 8:].decode("latin1").split()
        vals, k = [], 0
        while k < len(tok):                       # "index value" then nv-1 values
            vals.append([float(x) for x in tok[k + 1:k + 1 + nv]])
            k += 1 + nv
        a = np.array([v for v in vals if len(v) == nv])
    d = {n: a[:, k].copy() for k, n in enumerate(names)}
    return d


def pick(d, *names):
    for n in names:
        for k in (n, "v(%s)" % n, "i(%s)" % n, "%s#branch" % n):
            if k in d:
                return d[k]
    return None


def read_params(path):
    p = {}
    if path and os.path.exists(path):
        for line in open(path):
            s = line.replace("=", " ").split()
            if len(s) >= 2:
                try:
                    p[s[0].lower()] = float(s[1])
                except ValueError:
                    p[s[0].lower()] = s[1]
    return p


# ------------------------------------------------------------------ helpers
def crossings(t, x, th, rising=True):
    s = (x[:-1] < th) & (x[1:] >= th) if rising else (x[:-1] >= th) & (x[1:] < th)
    i = np.where(s)[0]
    return t[i] + (th - x[i]) * (t[i + 1] - t[i]) / (x[i + 1] - x[i])


def debounce(te, tmin):
    if len(te) == 0:
        return te
    keep = [0]
    for j in range(1, len(te)):
        if te[j] - te[keep[-1]] > tmin:
            keep.append(j)
    return te[keep]


def high_times(t, x, th, t0, t1):
    r = crossings(t, x, th, True)
    f = crossings(t, x, th, False)
    out = []
    for a in r[(r >= t0) & (r <= t1)]:
        nf = f[f > a]
        if len(nf):
            out.append(nf[0] - a)
    return np.array(out)


def welch(x, fs, nseg):
    step = max(1, nseg // 2)
    w = np.hanning(nseg)
    acc, n = 0, 0
    idx = np.arange(nseg)
    for s in range(0, len(x) - nseg + 1, step):
        seg = x[s:s + nseg]
        seg = seg - np.polyval(np.polyfit(idx, seg, 1), idx)
        acc = acc + np.abs(np.fft.rfft(seg * w)) ** 2
        n += 1
    f = np.fft.rfftfreq(nseg, 1 / fs)
    return f, 2 * acc / max(n, 1) / (fs * np.sum(w ** 2)), n


def band_db(f, S, f0, rel=1.5):
    """single-sideband L(f0) in dBc/Hz, averaged over f0/rel .. f0*rel"""
    m = (f >= f0 / rel) & (f <= f0 * rel)
    if not m.any() or f0 > f[-1]:
        return float("nan")
    return float(10 * np.log10(S[m].mean() / 2 + 1e-30))


def fmt(v, nd=3):
    if v is None:
        return "-"
    if isinstance(v, str):
        return v
    if isinstance(v, float) and np.isnan(v):
        return "n/a"
    return ("%%.%dg" % (nd + 2)) % v if abs(v) >= 1e4 or (abs(v) < 1e-2 and v != 0) else ("%%.%df" % nd) % v


# ------------------------------------------------------------------ analysis
def analyse(d, P, outdir, t0=None, t1=None, fref=FREF, log_text=""):
    M, notes = {}, []
    t = d["time"]
    dvdd, avdd = float(P.get("dvdd", 1.8)), float(P.get("avdd", 3.3))
    nexp = float(P.get("nexp", 0)) or None
    nz = P.get("nz", None)
    tstop = float(P.get("tstop", t[-1]))
    t0 = float(P.get("tstart", 30e-6)) if t0 is None else t0
    t1 = t[-1] if t1 is None else min(t1, t[-1])
    vo, vr, vf = pick(d, "dvout"), pick(d, "vin_ref"), pick(d, "vin_osc")
    vc, up, dn = pick(d, "v_control"), pick(d, "x1.up_pfd"), pick(d, "x1.down_pfd")
    if vo is None or vr is None:
        sys.exit("ERROR: v(dvout) and v(vin_ref) must be in the raw file. Found: %s" % ", ".join(sorted(d)))
    th = dvdd / 2

    # ---- run status
    M["sim_end_us"] = t[-1] * 1e6
    M["tstop_us"] = tstop * 1e6
    aborted = bool(re.search(r"aborted|timestep too small", log_text, re.I)) or t[-1] < 0.99 * tstop
    if aborted:
        notes.append("Simulation ended at %.2f us, requested %.2f us (ngspice aborted)." % (t[-1] * 1e6, tstop * 1e6))
        m = re.search(r"(timestep too small.*)", log_text, re.I)
        if m:
            notes.append("ngspice: " + m.group(1).strip()[:200])
    if t1 - t0 < 2e-6:
        t0 = max(0.0, t1 - 2e-6)
        notes.append("Analysis window moved to %.2f-%.2f us because the run is too short." % (t0 * 1e6, t1 * 1e6))
    win = t1 - t0
    M["window_start_us"], M["window_end_us"], M["window_len_us"] = t0 * 1e6, t1 * 1e6, win * 1e6
    noise_ok = (not aborted) and win >= 20e-6
    if win < 20e-6:
        notes.append("Window %.1f us is shorter than 20 us: phase noise below 1 MHz and integrated jitter are NOT valid." % (win * 1e6))
    if nz is not None and float(nz) == 0:
        notes.append("nz=0: injected noise is OFF. Jitter and phase noise show only numerical noise and spurs.")
    M["status"] = "ABORTED" if aborted else ("SHORT_WINDOW" if win < 20e-6 else "VALID")

    # ---- output edges and frequency
    guess = (nexp or 45) * fref
    te_all = debounce(crossings(t, vo, th, True), 0.3 / guess)
    te = te_all[(te_all >= t0) & (te_all <= t1)]
    if len(te) < 50:
        sys.exit("ERROR: only %d output edges in the window: the PLL output is not toggling." % len(te))
    k = np.arange(len(te))
    fit = np.polyfit(k, te, 1)
    T0 = fit[0]
    f0 = 1 / T0
    tr_all = crossings(t, vr, th, True)
    trw = tr_all[(tr_all >= t0) & (tr_all <= t1)]
    fref_m = (len(trw) - 1) / (trw[-1] - trw[0]) if len(trw) > 2 else fref
    M["f_ref_MHz"] = fref_m / 1e6
    M["f_out_MHz"] = f0 / 1e6
    M["N_measured"] = f0 / fref_m
    M["N_expected"] = nexp if nexp else float("nan")
    if nexp:
        M["f_expected_MHz"] = nexp * fref_m / 1e6
        M["f_error_ppm"] = (M["N_measured"] / nexp - 1) * 1e6
        M["f_error_kHz"] = (f0 - nexp * fref_m) / 1e3
    M["resolution_design_kHz"] = fref / 4096 / 1e3
    M["ref_cycles_in_window"] = len(trw) - 1

    # ---- duty cycle, rise / fall time
    ht = high_times(t, vo, th, t0, t1)
    M["duty_cycle_pct"] = 100 * np.mean(ht) / T0 if len(ht) else float("nan")
    def edge_time(rising):
        a = crossings(t, vo, 0.1 * dvdd if rising else 0.9 * dvdd, rising)
        b = crossings(t, vo, 0.9 * dvdd if rising else 0.1 * dvdd, rising)
        a, b = a[(a >= t0) & (a <= t1)], b[(b >= t0) & (b <= t1)]
        j = np.searchsorted(a, b) - 1
        ok = j >= 0
        dt = b[ok] - a[j[ok]]
        dt = dt[dt < T0 / 2]
        return float(np.median(dt)) * 1e12 if len(dt) else float("nan")
    M["rise_time_10_90_ps"], M["fall_time_90_10_ps"] = edge_time(True), edge_time(False)

    # ---- time jitter
    tie = te - np.polyval(fit, k)
    per = np.diff(te)
    c2c = np.diff(per)
    M["tie_rms_ps"], M["tie_pp_ps"] = tie.std() * 1e12, np.ptp(tie) * 1e12
    M["period_jitter_rms_ps"], M["period_jitter_pp_ps"] = per.std() * 1e12, np.ptp(per) * 1e12
    M["c2c_jitter_rms_ps"], M["c2c_jitter_pp_ps"] = c2c.std() * 1e12, np.ptp(c2c) * 1e12

    # ---- phase noise from the TIE
    phi = 2 * np.pi * f0 * tie
    fs = f0                                    # one phase sample per output cycle
    nseg = int(round(fs / 50e3))               # 50 kHz bins
    nseg = min(nseg, len(phi) // 2)
    f, S, navg = welch(phi, fs, nseg)
    M["psd_bin_kHz"], M["psd_averages"] = fs / nseg / 1e3, navg
    M["pn_100kHz_dBcHz"] = band_db(f[1:], S[1:], 100e3) if fs / nseg < 70e3 else float("nan")
    M["pn_1MHz_dBcHz"] = band_db(f[1:], S[1:], 1e6)
    M["pn_10MHz_dBcHz"] = band_db(f[1:], S[1:], 10e6)
    flo = max(100e3, 2 * fs / nseg)
    sel = (f >= flo * 0.999) & (f <= 10e6 * 1.001)
    M["jitter_int_band"] = "%.0f kHz - 10 MHz" % (flo / 1e3)
    M["jitter_rms_int_ps"] = float(np.sqrt(trapz(S[sel], f[sel])) / (2 * np.pi * f0) * 1e12) if sel.sum() > 2 else float("nan")

    # ---- spurs in the phase spectrum
    Nint = int(round(M["N_measured"]))
    integer_mode = abs(M["N_measured"] - Nint) < 2e-3 and (not nexp or abs(nexp - round(nexp)) < 1e-9)
    M["mode"] = "integer" if integer_mode else "fractional"
    spurs = []
    if integer_mode:
        Mref = len(phi) // Nint                        # whole reference cycles -> fref lands on a bin
        x = phi[:Mref * Nint] - phi[:Mref * Nint].mean()
        X = np.abs(np.fft.rfft(x)) * 2 / len(x)
        for h in (1, 2, 3):
            if h * Mref < len(X):
                spurs.append((h * fs / Nint, 20 * np.log10(max(X[h * Mref], 1e-15) / 2)))
        M["spur_method"] = "coherent FFT of phase over %d reference cycles" % Mref
    else:
        x = phi - phi.mean()
        w = np.hanning(len(x))
        X = np.abs(np.fft.rfft(x * w)) * 2 / np.sum(w)
        fx = np.fft.rfftfreq(len(x), 1 / fs)
        adb = 20 * np.log10(np.maximum(X, 1e-15) / 2)
        band = (fx >= 100e3) & (fx <= 30e6)
        ii = np.where((adb[1:-1] > adb[:-2]) & (adb[1:-1] > adb[2:]) & band[1:-1])[0] + 1
        cand = []
        for i in ii:                                  # compare with the local noise floor
            left, right = adb[max(i - 30, 1):max(i - 4, 1)], adb[i + 5:i + 31]
            if len(left) >= 8 and len(right) >= 8:
                fl = max(np.median(left), np.median(right))   # safe on a sloped noise floor
                if adb[i] > fl + 12:
                    cand.append((adb[i], i, adb[i] - fl))
        cand = sorted(cand, reverse=True)[:5]
        spurs = [(float(fx[i]), float(a)) for a, i, _ in cand]
        M["spur_method"] = "peak search in phase spectrum, peaks > 12 dB above the local floor"
        if nexp:
            fo = (nexp - np.floor(nexp)) * fref_m
            fo = min(fo, fref_m - fo)
            j = int(np.argmin(np.abs(fx - fo)))
            M["spur_frac_offset_MHz"] = fo / 1e6
            M["spur_frac_dBc"] = float(adb[max(j - 2, 0):j + 3].max())
    M["spurs"] = [[a / 1e6, b] for a, b in spurs]
    M["spur_fref_dBc"] = spurs[0][1] if integer_mode and spurs else float("nan")
    M["spur_largest_dBc"] = max(b for a, b in spurs) if spurs else float("nan")
    M["spur_largest_offset_MHz"] = max(spurs, key=lambda s: s[1])[0] / 1e6 if spurs else float("nan")

    # ---- output spectrum (voltage FFT around the carrier)
    dt = T0 / 32
    nfft = int(2 ** np.floor(np.log2(win / dt)))
    ts = t1 - nfft * dt + np.arange(nfft) * dt
    xs = np.interp(ts, t, vo)
    wv = np.hanning(nfft)
    Y = np.abs(np.fft.rfft((xs - xs.mean()) * wv))
    fr = np.fft.rfftfreq(nfft, dt)
    Yd = 20 * np.log10(Y / Y.max() + 1e-15)
    ic = int(np.argmax(Y))
    M["spectrum_bin_kHz"] = (fr[1] - fr[0]) / 1e3
    def spec_level(off):
        j = np.argmin(np.abs(fr - (fr[ic] + off)))
        return float(Yd[max(j - 2, 0):j + 3].max())
    M["spectrum_spur_fref_dBc"] = max(spec_level(fref_m), spec_level(-fref_m))
    if 2 * fr[ic] < fr[-1]:
        jh = np.argmin(np.abs(fr - 2 * fr[ic]))
        j3 = np.argmin(np.abs(fr - 3 * fr[ic]))
        M["harmonic2_dBc"] = float(Yd[max(jh - 3, 0):jh + 4].max())
        M["harmonic3_dBc"] = float(Yd[max(j3 - 3, 0):j3 + 4].max()) if j3 + 4 < len(Yd) else float("nan")

    # ---- reference / feedback alignment, PFD pulses
    if vf is not None:
        tf_ = crossings(t, vf, th, True)
        tf_ = tf_[(tf_ >= t0 - 50e-9) & (tf_ <= t1 + 50e-9)]
        if len(tf_) > 2 and len(trw) > 2:
            j = np.clip(np.searchsorted(tf_, trw), 1, len(tf_) - 1)
            near = np.where(np.abs(tf_[j] - trw) < np.abs(tf_[j - 1] - trw), tf_[j], tf_[j - 1])
            e = near - trw
            M["static_phase_offset_ps"] = float(np.mean(e)) * 1e12
            M["ref_fb_error_rms_ps"] = float(np.std(e)) * 1e12
    for nm, sig in (("up", up), ("down", dn)):
        if sig is not None:
            h = high_times(t, sig, th, t0, t1)
            M["%s_pulse_ps" % nm] = float(np.mean(h)) * 1e12 if len(h) else 0.0

    # ---- lock time (frequency within +-0.1 % of the final value)
    mavg = 2 if integer_mode else 32                     # reference cycles per frequency estimate
    nav = max(2, int(round(mavg * M["N_measured"])))
    if len(te_all) > nav + 2:
        finst = nav / (te_all[nav:] - te_all[:-nav])
        tlk = te_all[nav:]                               # time stamp = end of the averaging window
        for tol, key in ((1e-3, "lock_time_us"), (1e-2, "lock_time_1pct_us")):
            bad = np.where(np.abs(finst / f0 - 1) > tol)[0]
            M[key] = (tlk[bad[-1]] if len(bad) else tlk[0]) * 1e6
            if len(bad) and tlk[bad[-1]] > t0:
                notes.append("Frequency leaves the %.1f %% band inside the analysis window (at %.2f us): lock time or window is not valid." % (tol * 100, tlk[bad[-1]] * 1e6))
        M["lock_averaging_ref_cycles"] = mavg
    else:
        finst, tlk = np.array([f0]), np.array([t1])
        M["lock_time_us"] = float("nan")

    # ---- control voltage and power
    mw = (t >= t0) & (t <= t1)
    if vc is not None:
        M["vctrl_avg_V"] = float(trapz(vc[mw], t[mw]) / win)
        M["vctrl_pp_mV"] = float(np.ptp(vc[mw])) * 1e3
    ptot, found = 0.0, False
    for nm, sup in SUPPLIES:
        cur = pick(d, nm)
        if cur is not None:
            p = -trapz(cur[mw], t[mw]) / win * (dvdd if sup == "dvdd" else avdd)
            M["power_%s_mW" % nm] = p * 1e3
            ptot += p
            found = True
    M["power_total_mW"] = ptot * 1e3 if found else float("nan")

    # ---- eye diagram, folded on the fitted ideal clock
    tff = crossings(t, vo, th, False)
    tff = tff[(tff >= t0) & (tff <= t1)]
    kf = np.round((tff - fit[1]) / T0 - 0.5)
    fall_rel = tff - (fit[1] + T0 * kf)                  # falling edge position inside the period
    rise_rel = tie
    eye_hi = fall_rel.min() - rise_rel.max()            # open "1" region
    eye_lo = (T0 + rise_rel.min()) - fall_rel.max()      # open "0" region
    M["eye_width_ps"] = float(min(eye_hi, eye_lo)) * 1e12
    M["eye_width_pct_UI"] = 100 * min(eye_hi, eye_lo) / (T0 / 2)
    ng = 64
    tg = np.arange(t0, t1, T0 / ng)
    vg = np.interp(tg, t, vo)
    ph = ((tg - fit[1]) / T0) % 1.0
    hm = np.mean(fall_rel) / T0
    chi = np.abs(ph - hm / 2) < 0.05
    clo = np.abs(ph - (hm + 1) / 2) < 0.05
    M["eye_height_V"] = float(vg[chi].min() - vg[clo].max()) if chi.any() and clo.any() else float("nan")
    M["v_high_V"] = float(np.median(vg[chi])) if chi.any() else float("nan")
    M["v_low_V"] = float(np.median(vg[clo])) if clo.any() else float("nan")

    # ---- divider control (from the SDM or forced)
    d0, d1 = pick(d, "dctl0"), pick(d, "dctl1")
    if d0 is not None and d1 is not None:
        b0, b1 = d0[mw] > th, d1[mw] > th
        M["divctrl_toggles"] = int(np.sum(b0[1:] != b0[:-1]) + np.sum(b1[1:] != b1[:-1]))
        M["divctrl_state"] = "%d%d" % (int(b1.mean() > 0.5), int(b0.mean() > 0.5)) if M["divctrl_toggles"] == 0 else "toggling"
        if M["mode"] == "integer" and M["divctrl_toggles"] > 0:
            notes.append("Integer mode, but DIV_ctrl toggles %d times in the window." % M["divctrl_toggles"])
    # ---- validity flags
    M["noise_results_valid"] = bool(noise_ok)
    M["notes"] = notes

    # ================================================================ plots
    os.makedirs(outdir, exist_ok=True)
    us = 1e6
    # 1. waveforms
    fig, ax = plt.subplots(4, 1, figsize=(10, 9))
    if vc is not None:
        ax[0].plot(t * us, vc, lw=0.7)
        ax[0].axvspan(t0 * us, t1 * us, color="y", alpha=0.15, label="analysis window")
        ax[0].set_ylabel("Vctrl [V]")
        ax[0].legend(loc="lower right", fontsize=8)
    ax[0].set_title("Waveforms (%s)" % P.get("tag", ""))
    zs, ze = t1 - 3 / fref_m, t1
    mz = (t >= zs) & (t <= ze)
    ns = 1e9
    ax[1].plot((t[mz] - t1) * ns, vr[mz], label="vin_ref")
    if vf is not None:
        ax[1].plot((t[mz] - t1) * ns, vf[mz], "--", label="vin_osc (divider)")
    ax[1].set_ylabel("[V]"); ax[1].legend(loc="upper right", fontsize=8)
    if up is not None:
        ax[2].plot((t[mz] - t1) * ns, up[mz], label="UP")
    if dn is not None:
        ax[2].plot((t[mz] - t1) * ns, dn[mz], "--", label="DOWN")
    ax[2].set_ylabel("PFD [V]"); ax[2].legend(loc="upper right", fontsize=8)
    zo = (t >= t1 - 6 * T0) & (t <= t1)
    ax[3].plot((t[zo] - t1) * ns, vo[zo])
    ax[0].set_xlabel("time [us]")
    ax[2].set_xlabel("time before end of run [ns]")
    ax[3].set_xlabel("time before end of run [ns]"); ax[3].set_ylabel("dvout [V]")
    for a in ax:
        a.grid(True, alpha=0.4)
    fig.tight_layout(); fig.savefig(os.path.join(outdir, "waveforms.png"), dpi=90); plt.close(fig)

    # 2. lock
    fig, ax = plt.subplots(2, 1, figsize=(10, 6), sharex=True)
    ax[0].plot(tlk * us, (finst / f0 - 1) * 100, lw=0.7)
    for y in (0.1, -0.1):
        ax[0].axhline(y, color="r", ls="--", lw=0.8)
    ax[0].set_ylim(-3, 3); ax[0].set_ylabel("frequency error [%]")
    ax[0].set_title("Lock: |error| < 0.1 %% after %s us  (spec 6 typ / 20 max)" % fmt(M.get("lock_time_us"), 2))
    if vc is not None:
        ax[1].plot(t * us, vc, lw=0.7)
    ax[1].set_xlabel("time [us]"); ax[1].set_ylabel("Vctrl [V]")
    for a in ax:
        a.grid(True, alpha=0.4)
    fig.tight_layout(); fig.savefig(os.path.join(outdir, "lock.png"), dpi=90); plt.close(fig)

    # 3. phase noise
    fig, ax = plt.subplots(figsize=(9, 5.5))
    L = 10 * np.log10(S[1:] / 2 + 1e-30)
    ax.semilogx(f[1:], L, lw=0.8, label="L(f) from TIE")
    ax.axvspan(flo, 10e6, color="y", alpha=0.15, label="jitter band")
    ax.plot([1e6], [-80], "g^", ms=9, label="spec typ -80")
    ax.plot([1e6], [-70], "rv", ms=9, label="spec max -70")
    ax.plot([1e6], [M["pn_1MHz_dBcHz"]], "ko", label="measured %.1f" % M["pn_1MHz_dBcHz"])
    ax.set_xlabel("offset frequency [Hz]"); ax.set_ylabel("L(f) [dBc/Hz]")
    ax.set_title("Phase noise, carrier %.2f MHz, RMS jitter (%s) = %s ps%s" % (f0 / 1e6, M["jitter_int_band"], fmt(M["jitter_rms_int_ps"], 2), "" if noise_ok else "  [NOT VALID]"))
    ax.grid(True, which="both", alpha=0.4); ax.legend(fontsize=8)
    fig.tight_layout(); fig.savefig(os.path.join(outdir, "phase_noise.png"), dpi=90); plt.close(fig)

    # 4. jitter
    fig, ax = plt.subplots(1, 3, figsize=(13, 4))
    ax[0].plot(te * us, tie * 1e12, lw=0.4)
    ax[0].set_title("TIE (rms %.2f ps)" % M["tie_rms_ps"]); ax[0].set_xlabel("time [us]"); ax[0].set_ylabel("[ps]")
    ax[1].hist(tie * 1e12, bins=80); ax[1].set_title("TIE histogram"); ax[1].set_xlabel("[ps]")
    ax[2].hist((per - T0) * 1e12, bins=80); ax[2].set_title("Period jitter (rms %.2f ps)" % M["period_jitter_rms_ps"]); ax[2].set_xlabel("period - T0 [ps]")
    for a in ax:
        a.grid(True, alpha=0.4)
    fig.tight_layout(); fig.savefig(os.path.join(outdir, "jitter.png"), dpi=90); plt.close(fig)

    # 5. eye: up to 1500 output cycles overlaid, 2 periods each, time 0 = ideal rising edge
    from matplotlib.collections import LineCollection
    fig, ax = plt.subplots(figsize=(9, 5.5))
    xe = np.linspace(-0.25, 1.75, 300) * T0
    sel_k = np.linspace(0, len(te) - 3, min(1500, len(te) - 2)).astype(int)
    segs = [np.column_stack([xe * 1e12, np.interp(fit[1] + T0 * kk + xe, t, vo)]) for kk in sel_k]
    ax.add_collection(LineCollection(segs, colors="tab:blue", alpha=0.06, linewidths=0.8))
    ax.set_xlim(xe[0] * 1e12, xe[-1] * 1e12)
    ax.set_ylim(-0.1 * dvdd, 1.1 * dvdd)
    ax.axhline(th, color="gray", lw=0.6, ls=":")
    ax.set_xlabel("time from ideal rising edge [ps]  (%d cycles)" % len(sel_k)); ax.set_ylabel("dvout [V]")
    ax.set_title("Eye diagram: width %.1f ps (%.1f %% of half period), height %.3f V" % (M["eye_width_ps"], M["eye_width_pct_UI"], M["eye_height_V"]))
    ax.grid(True, alpha=0.4)
    fig.tight_layout(); fig.savefig(os.path.join(outdir, "eye.png"), dpi=90); plt.close(fig)

    # 6. spectrum
    fig, ax = plt.subplots(2, 1, figsize=(10, 7))
    mk = np.abs(fr - fr[ic]) < 35e6
    ax[0].plot((fr[mk] - fr[ic]) / 1e6, Yd[mk], lw=0.6)
    ax[0].set_ylim(-110, 5); ax[0].set_xlabel("offset from carrier [MHz]"); ax[0].set_ylabel("[dBc]")
    ax[0].set_title("Output spectrum (Hann FFT of dvout, bin %.1f kHz), ref spur %.1f dBc" % (M["spectrum_bin_kHz"], M["spectrum_spur_fref_dBc"]))
    mk2 = fr < 4.2 * fr[ic]
    ax[1].plot(fr[mk2] / 1e6, Yd[mk2], lw=0.6)
    ax[1].set_ylim(-110, 5); ax[1].set_xlabel("frequency [MHz]"); ax[1].set_ylabel("[dBc]")
    ax[1].set_title("Output spectrum, harmonics")
    for a in ax:
        a.grid(True, alpha=0.4)
    fig.tight_layout(); fig.savefig(os.path.join(outdir, "spectrum.png"), dpi=90); plt.close(fig)
    return M


# ------------------------------------------------------------------ reports
def git_commit(path):
    try:
        c = subprocess.check_output(["git", "rev-parse", "--short", "HEAD"], cwd=path, stderr=subprocess.DEVNULL).decode().strip()
        dirty = subprocess.call(["git", "diff", "--quiet", "HEAD", "--", "xschem"], cwd=path, stderr=subprocess.DEVNULL)
        return c + ("+local changes in xschem/" if dirty else "")
    except Exception:
        return "unknown"


ROWS = [  # key, label, unit, spec key, is a noise result
    ("f_out_MHz", "Output frequency", "MHz", None, 0),
    ("N_measured", "Division ratio N measured", "", None, 0),
    ("N_expected", "Division ratio N expected", "", None, 0),
    ("f_error_ppm", "Frequency error vs N expected", "ppm", None, 0),
    ("resolution_design_kHz", "Frequency resolution (design, fref/4096)", "kHz", None, 0),
    ("lock_time_us", "Lock time (to +-0.1 %)", "us", "lock_time_us", 0),
    ("pn_100kHz_dBcHz", "Phase noise at 100 kHz", "dBc/Hz", None, 1),
    ("pn_1MHz_dBcHz", "Phase noise at 1 MHz", "dBc/Hz", "pn_1MHz_dBcHz", 1),
    ("pn_10MHz_dBcHz", "Phase noise at 10 MHz", "dBc/Hz", None, 1),
    ("jitter_rms_int_ps", "RMS jitter, integrated", "ps", "jitter_rms_int_ps", 1),
    ("tie_rms_ps", "TIE jitter rms", "ps", None, 1),
    ("tie_pp_ps", "TIE jitter peak-peak", "ps", None, 1),
    ("period_jitter_rms_ps", "Period jitter rms", "ps", None, 1),
    ("c2c_jitter_rms_ps", "Cycle-to-cycle jitter rms", "ps", None, 1),
    ("spur_fref_dBc", "Reference spur (phase spectrum)", "dBc", None, 0),
    ("spectrum_spur_fref_dBc", "Reference spur (output spectrum)", "dBc", None, 0),
    ("spur_frac_dBc", "Fractional spur at K/4096*fref offset", "dBc", None, 0),
    ("spur_frac_offset_MHz", "Fractional spur offset", "MHz", None, 0),
    ("spur_largest_dBc", "Largest spur (phase spectrum)", "dBc", None, 0),
    ("spur_largest_offset_MHz", "Largest spur offset", "MHz", None, 0),
    ("eye_width_ps", "Eye width", "ps", None, 1),
    ("eye_width_pct_UI", "Eye width (of half period)", "%", None, 1),
    ("eye_height_V", "Eye height", "V", None, 0),
    ("duty_cycle_pct", "Duty cycle", "%", "duty_cycle_pct", 0),
    ("rise_time_10_90_ps", "Rise time 10-90 %", "ps", None, 0),
    ("fall_time_90_10_ps", "Fall time 90-10 %", "ps", None, 0),
    ("static_phase_offset_ps", "Static phase offset (fb - ref)", "ps", None, 0),
    ("up_pulse_ps", "UP pulse width (locked)", "ps", None, 0),
    ("down_pulse_ps", "DOWN pulse width (locked)", "ps", None, 0),
    ("divctrl_state", "DIV_ctrl[1:0] in window", "", None, 0),
    ("divctrl_toggles", "DIV_ctrl toggles in window", "", None, 0),
    ("vctrl_avg_V", "Vctrl average", "V", None, 0),
    ("vctrl_pp_mV", "Vctrl ripple peak-peak", "mV", None, 0),
    ("power_v19_mW", "Power, i(v19) x DVDD", "mW", None, 0),
    ("power_v20_mW", "Power, i(v20) x AVDD", "mW", None, 0),
    ("power_vpwr_mW", "Power, i(vpwr) x DVDD (std cells)", "mW", None, 0),
    ("power_total_mW", "Power total", "mW", "power_total_mW", 0),
]


def status_of(M, key, spec, noise):
    v = M.get(key)
    if v is None or (isinstance(v, float) and np.isnan(v)):
        return "n/a"
    if key == "resolution_design_kHz":
        return "design value"
    if noise and not M["noise_results_valid"]:
        return "NOT VALID"
    if not spec:
        return "info"
    typ, lo, hi, _ = SPEC[spec]
    if (lo is not None and v < lo) or (hi is not None and v > hi):
        return "FAIL"
    return "PASS"


def write_reports(M, P, outdir, tag, meta, root):
    M["tag"], M["date"], M["git_commit"] = tag, datetime.datetime.now().strftime("%Y-%m-%d %H:%M"), git_commit(root)
    M["params"] = {**{k: v for k, v in P.items() if k != "tag"}, **meta}
    rows = []
    for key, label, unit, spec, noise in ROWS:
        if key not in M:
            continue
        st = status_of(M, key, spec, noise)
        typ = lo = hi = None
        if spec:
            typ, lo, hi, _ = SPEC[spec]
        lim = ("%s .. %s" % (fmt(lo, 0) if lo is not None else "", fmt(hi, 0) if hi is not None else "")).strip(" .") if spec else ""
        rows.append((label, M[key], unit, "" if typ is None else typ, lim, st, key))
    # csv
    with open(os.path.join(outdir, "metrics.csv"), "w") as fh:
        fh.write("metric,key,value,unit,spec_typ,spec_limits,status\n")
        for label, v, unit, typ, lim, st, key in rows:
            fh.write('"%s",%s,%s,%s,%s,"%s",%s\n' % (label, key, fmt(v, 4), unit, typ, lim, st))
    # json
    def clean(o):
        if isinstance(o, dict):
            return {k: clean(v) for k, v in o.items()}
        if isinstance(o, (list, tuple)):
            return [clean(v) for v in o]
        if isinstance(o, (np.floating, float)):
            return None if np.isnan(o) else round(float(o), 6)
        if isinstance(o, np.integer):
            return int(o)
        if isinstance(o, np.bool_):
            return bool(o)
        return o
    json.dump(clean(M), open(os.path.join(outdir, "metrics.json"), "w"), indent=1)
    # text and markdown
    pr = M["params"]
    head = [
        "PLL noise analysis: %s" % tag,
        "Date %s, git commit %s" % (M["date"], M["git_commit"]),
        "Corner %s, DVDD %s V, AVDD %s V, T %s C, nw %s, kw %s, mode %s, noise nz %s" % tuple(fmt(pr.get(k, "?"), 2) if not isinstance(pr.get(k), str) else pr.get(k) for k in ("corner", "dvdd", "avdd", "tempv", "nw", "kw", "mode", "nz")),
        "Run status: %s (simulated %.2f of %.2f us), analysis window %.2f-%.2f us, %d reference cycles" % (M["status"], M["sim_end_us"], M["tstop_us"], M["window_start_us"], M["window_end_us"], M["ref_cycles_in_window"]),
    ]
    w = max(len(r[0]) for r in rows)
    txt = head + [""] + ["%-*s  %12s %-7s %s" % (w, r[0], fmt(r[1]), r[2], r[5]) for r in rows]
    txt += ["", "Spurs (%s): " % M["spur_method"] + ("; ".join("%.3f MHz %.1f dBc" % (a, b) for a, b in M["spurs"]) or "none")]
    txt += ["NOTE: " + n for n in M["notes"]]
    open(os.path.join(outdir, "results.txt"), "w").write("\n".join(txt) + "\n")
    md = ["# PLL noise analysis: `%s`" % tag, ""] + ["- " + h for h in head[1:]] + [""]
    if M["notes"]:
        md += ["> **Warnings**"] + ["> - " + n for n in M["notes"]] + [""]
    md += ["| Metric | Value | Unit | Spec typ | Spec limits | Status |", "|---|---:|---|---:|---|---|"]
    md += ["| %s | %s | %s | %s | %s | %s |" % (r[0], fmt(r[1]), r[2], r[3], r[4], ("**%s**" % r[5]) if r[5] in ("FAIL", "NOT VALID") else r[5]) for r in rows]
    md += ["", "Spurs (%s): " % M["spur_method"] + ("; ".join("%.3f MHz %.1f dBc" % (a, b) for a, b in M["spurs"]) or "none"), "",
           "Method and limits: see `docs/NOISE_ANALYSIS.md`. Injected noise levels are placeholders until calibrated (NOT VERIFIED).", ""]
    for img, title in (("waveforms", "Waveforms"), ("lock", "Lock"), ("phase_noise", "Phase noise"), ("jitter", "Jitter"), ("eye", "Eye diagram"), ("spectrum", "Spectrum")):
        md += ["## %s" % title, "![%s](%s.png)" % (title, img), ""]
    open(os.path.join(outdir, "summary.md"), "w").write("\n".join(md))
    print("\n".join(txt))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("raw")
    ap.add_argument("--params")
    ap.add_argument("--outdir")
    ap.add_argument("--tag")
    ap.add_argument("--log")
    ap.add_argument("--tstart", type=float)
    ap.add_argument("--tend", type=float)
    ap.add_argument("--meta", nargs="*", default=[])
    a = ap.parse_args()
    raw = os.path.abspath(a.raw)
    here = os.path.dirname(raw)
    P = read_params(a.params or os.path.join(here, "run_params.txt"))
    if not P:
        print("WARNING: run_params.txt not found, using defaults dvdd=1.8 avdd=3.3 tstart=30u", file=sys.stderr)
    meta = dict(m.split("=", 1) for m in a.meta if "=" in m)
    tag = a.tag or os.path.basename(here)
    P["tag"] = tag
    outdir = os.path.abspath(a.outdir or here)
    logf = a.log or os.path.join(here, "ngspice.log")
    log_text = open(logf, errors="replace").read() if os.path.exists(logf) else ""
    d = read_raw(raw)
    M = analyse(d, P, outdir, a.tstart, a.tend, log_text=log_text)
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    write_reports(M, P, outdir, tag, meta, root)


if __name__ == "__main__":
    main()
