#!/usr/bin/env python3
"""Collect results/noise/*/metrics.json into results/noise/README.md (one table for all runs).
Also measures the frequency step between runs that differ only in kw (frequency resolution test).
usage: python3 scripts/noise_index.py results/noise"""
import glob, json, os, sys

base = sys.argv[1] if len(sys.argv) > 1 else "results/noise"
runs = []
for f in sorted(glob.glob(os.path.join(base, "*", "metrics.json"))):
    try:
        runs.append(json.load(open(f)))
    except Exception as e:
        print("skip %s: %s" % (f, e))


def g(m, k, nd=2):
    v = m.get(k)
    if v is None:
        return "-"
    if isinstance(v, (int, float)):
        return ("%%.%df" % nd) % v
    return str(v)


cols = [("Run", None), ("Status", "status"), ("f out MHz", "f_out_MHz"), ("N meas", "N_measured"),
        ("Lock us", "lock_time_us"), ("PN 1 MHz dBc/Hz", "pn_1MHz_dBcHz"), ("Jitter ps", "jitter_rms_int_ps"),
        ("Ref spur dBc", "spectrum_spur_fref_dBc"), ("Frac spur dBc", "spur_frac_dBc"), ("Eye width ps", "eye_width_ps"),
        ("Duty %", "duty_cycle_pct"), ("Power mW", "power_total_mW"), ("Commit", "git_commit"), ("Date", "date")]
out = ["# Noise analysis runs", "",
       "Made by `scripts/noise_index.py`. Each run folder has `summary.md` with plots. Spec: lock < 20 us, "
       "PN(1 MHz) < -70 dBc/Hz, RMS jitter (100 kHz-10 MHz) < 100 ps, duty 40-60 %, power < 10 mW.", "",
       "| " + " | ".join(c for c, _ in cols) + " |", "|" + "---|" * len(cols)]
for m in runs:
    row = []
    for c, k in cols:
        if k is None:
            row.append("[%s](%s/summary.md)" % (m.get("tag"), m.get("tag")))
        elif k in ("pn_1MHz_dBcHz", "jitter_rms_int_ps") and not m.get("noise_results_valid"):
            row.append(g(m, k, 1) + " (not valid)")
        else:
            row.append(g(m, k, 3 if k == "N_measured" else (1 if k not in ("status", "git_commit", "date") else 0)))
    out.append("| " + " | ".join(row) + " |")

# frequency resolution from pairs with the same settings and different kw
key = lambda m: tuple(str(m.get("params", {}).get(k)) for k in ("corner", "dvdd", "avdd", "tempv", "nw", "nz"))
pairs = []
for i, a in enumerate(runs):
    for b in runs[i + 1:]:
        ka, kb = a.get("params", {}).get("kw"), b.get("params", {}).get("kw")
        if key(a) == key(b) and ka is not None and kb is not None and float(ka) != float(kb) and a.get("status") == b.get("status") == "VALID":
            step = (b["f_out_MHz"] - a["f_out_MHz"]) * 1e3 / (float(kb) - float(ka))
            pairs.append("| %s | %s | %.0f | %.0f | %.4f | 2.4414 |" % (a["tag"], b["tag"], float(ka), float(kb), step))
if pairs:
    out += ["", "## Frequency resolution (measured step per 1 LSB of K)", "",
            "| Run A | Run B | kw A | kw B | kHz per LSB | design kHz |", "|---|---|---|---|---|---|"] + pairs
open(os.path.join(base, "README.md"), "w").write("\n".join(out) + "\n")
print("index: %d runs -> %s" % (len(runs), os.path.join(base, "README.md")))
