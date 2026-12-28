import sys
import numpy as np

fn = sys.argv[1] if len(sys.argv) > 1 else "pll_wave.txt"
dvdd = float(sys.argv[2]) if len(sys.argv) > 2 else 1.8
avdd = float(sys.argv[3]) if len(sys.argv) > 3 else 3.3
nexp = float(sys.argv[4]) if len(sys.argv) > 4 else 0.0
tol = float(sys.argv[5]) if len(sys.argv) > 5 else 0.01
win = float(sys.argv[6]) if len(sys.argv) > 6 else 0.7

d = np.loadtxt(fn, skiprows=1)
t = d[:, 0]
tend = t[-1]
col = {"ref": 1, "fb": 2, "dv": 3, "out": 4, "up": 5, "dn": 6, "upcp": 7, "dncp": 8, "vc": 9, "d0": 10, "d1": 11}

def rising(v, lev):
    i = np.where((v[:-1] < lev) & (v[1:] >= lev))[0]
    return t[i] + (lev - v[i]) * (t[i + 1] - t[i]) / (v[i + 1] - v[i])

def falling(v, lev):
    i = np.where((v[:-1] > lev) & (v[1:] <= lev))[0]
    return t[i] + (lev - v[i]) * (t[i + 1] - t[i]) / (v[i + 1] - v[i])

h = dvdd / 2
tref = rising(d[:, col["ref"]], h)
tfb = rising(d[:, col["fb"]], h)
tdv = rising(d[:, col["dv"]], h)
tout = rising(d[:, col["out"]], avdd / 2)
t0 = win * tend
res = [f"Run length = {tend*1e6:.2f} us, analysis window = {t0*1e6:.2f} to {tend*1e6:.2f} us"]

def freq(te):
    s = te[te >= t0]
    if len(s) < 3:
        return float("nan")
    return (len(s) - 1) / (s[-1] - s[0])

fref, ffb, fdv, fout = freq(tref), freq(tfb), freq(tdv), freq(tout)
res.append(f"Input clock (vin_ref) = {fref/1e6:.4f} MHz")
res.append(f"Feedback clock (vin_osc) = {ffb/1e6:.4f} MHz")
res.append(f"Output clock (dvout) = {fdv/1e6:.3f} MHz")
res.append(f"VCO output (out) = {fout/1e6:.3f} MHz")
res.append(f"Division ratio, fout/fref = {fdv/fref:.4f}")
if nexp > 0:
    res.append(f"Expected division ratio = {nexp:g}, error = {fdv/fref - nexp:+.4f}")
res.append(f"Lock check, |ffb - fref| / fref = {abs(ffb-fref)/fref*100:.4f} %")

vc = d[:, col["vc"]]
m = t >= t0
res.append(f"Vcontrol mean = {vc[m].mean():.4f} V")
res.append(f"Vcontrol ripple p-p = {(vc[m].max()-vc[m].min())*1e3:.2f} mV")
bad = np.where(abs(vc - vc[m].mean()) > tol)[0]
tl = t[bad[-1] + 1] if len(bad) and bad[-1] + 1 < len(t) else (0.0 if not len(bad) else float("nan"))
res.append(f"Lock time (Vcontrol within +/-{tol*1e3:.0f} mV of final) = {tl*1e6:.3f} us")

pe = []
tp = []
for r in tref[tref >= t0]:
    if len(tfb):
        j = np.argmin(abs(tfb - r))
        pe.append((tfb[j] - r) * 1e12)
        tp.append(r)
if pe:
    pe = np.array(pe)
    res.append(f"Phase error (fb - ref), mean = {pe.mean():.1f} ps, rms = {pe.std():.1f} ps")

for nm, key in (("UP", "up"), ("DOWN", "dn")):
    v = d[:, col[key]]
    r = rising(v, h)
    f = falling(v, h)
    w = []
    for a in r[r >= t0]:
        b = f[f > a]
        if len(b):
            w.append(b[0] - a)
    if w:
        res.append(f"PFD {nm} pulse, mean width = {np.mean(w)*1e12:.1f} ps, max = {np.max(w)*1e12:.1f} ps ({len(w)} pulses)")
    else:
        res.append(f"PFD {nm} pulse, none in window")

dc = (d[:, col["d1"]] > h) * 2 + (d[:, col["d0"]] > h) * 1
idx = np.searchsorted(t, tref[tref >= t0] + 0.5 * (1.0 / fref)) if fref == fref else []
idx = np.clip(idx, 0, len(t) - 1)
if len(idx):
    res.append(f"DIV_ctrl mean value = {dc[idx].mean():.4f}")

def write_raw(name, title, xname, xtype, xdata, cols):
    n = len(xdata)
    with open(name, "w") as f:
        f.write(f"Title: {title}\nDate: Fri Dec 11 2026\nPlotname: DC transfer characteristic\nFlags: real\n")
        f.write(f"No. Variables: {1+len(cols)}\nNo. Points: {n}\nVariables:\n")
        f.write(f"\t0\t{xname}\t{xtype}\n")
        for k, (cn, ct, _) in enumerate(cols):
            f.write(f"\t{k+1}\t{cn}\t{ct}\n")
        f.write("Values:\n")
        for i in range(n):
            f.write(f" {i}\t{xdata[i]:.9e}\n")
            for _, _, arr in cols:
                f.write(f"\t{arr[i]:.9e}\n")

if len(tfb) > 3 and len(tdv) > 3:
    cnt = np.searchsorted(tdv, tfb[1:]) - np.searchsorted(tdv, tfb[:-1])
    tc = tfb[1:]
    fi = cnt / (tfb[1:] - tfb[:-1]) / 1e6
    vcs = np.interp(tc, t, vc)
    cols = [("div_ratio", "voltage", cnt.astype(float)), ("fout_MHz", "voltage", fi), ("vcontrol", "voltage", vcs)]
    write_raw("pll_div.raw", "pll division ratio", "time", "time", tc, cols)
    s = cnt[tc >= t0]
    if len(s):
        res.append(f"Division ratio per cycle: min = {s.min():d}, max = {s.max():d}, mean = {s.mean():.4f}")

open("pll_results.txt", "w").write("\n".join(res) + "\n")
print("\n".join(res))
