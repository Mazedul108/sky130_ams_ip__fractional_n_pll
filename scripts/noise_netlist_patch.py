#!/usr/bin/env python3
"""Set the run parameters in a netlist made by xschem from fractional_pll_top_tb_noise.sch.

usage: noise_netlist_patch.py IN.spice OUT.spice --mode int|frac --corner tt
                              [--set name=value ...] [--option text] [--threads N]
  --set     changes .param values that already exist in the COMMANDS block (dvdd, avdd, tempv, nw, kw, nz, tstop, ...)
  --corner  changes the corner on the .lib ... sky130.lib.spice line (tt, ss, ff, sf, fs, ...)
  --mode    int : kw must be 0, frac: kw > 0. The netlist instances are never changed.
            force=0 (default): the SDM drives DIV_ctrl (at kw=0 it gives DIV_ctrl = [1, 0])
            force=1: Vd0/Vd1 drive DIV_ctrl, only allowed when the SDM is not in the netlist
  --option  extra ".option ..." line, e.g. --option "method=gear"
Prints RAW=<raw file name written by the COMMANDS block>.
"""
import argparse, re, sys

SDM_CELL = "sigma_delta_modulator_x12"


def die(msg):
    sys.exit("PATCH ERROR: " + msg)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("inp"); ap.add_argument("out")
    ap.add_argument("--mode", choices=["int", "frac"], required=True)
    ap.add_argument("--corner", required=True)
    ap.add_argument("--set", nargs="*", default=[])
    ap.add_argument("--option", default="")
    ap.add_argument("--threads", default="")
    a = ap.parse_args()
    lines = open(a.inp, errors="replace").read().splitlines()

    # logical lines (join "+" continuation lines) to find instances
    logical, cur = [], ""
    for l in lines:
        if l.startswith("+"):
            cur += " " + l[1:]
        else:
            if cur:
                logical.append(cur)
            cur = l
    logical.append(cur)
    sdm_inst = [l.split()[0] for l in logical if l[:1].lower() == "x" and l.split() and l.split()[-1].lower() == SDM_CELL.lower()]
    if not any(l[:1].lower() == "x" and l.split() and l.split()[-1].lower() == "fractional_pll_top" for l in logical):
        die("no fractional_pll_top instance in the netlist (symbol not found by xschem?)")
    if not any(l.strip().lower() == ".control" for l in lines):
        die("no .control section: is the noise COMMANDS block in the testbench?")

    # .param values
    sets = dict(s.split("=", 1) for s in a.set)
    kw = float(sets.get("kw", "0"))
    force = int(float(sets.get("force", "0")))
    if a.mode == "int" and kw != 0:
        die("mode=int needs kw=0 (got kw=%s). Use mode=frac for kw > 0." % sets["kw"])
    if a.mode == "frac" and kw == 0:
        die("mode=frac needs kw > 0")
    if force == 1 and sdm_inst:
        die("force=1 (Vd0/Vd1 on), but the SDM (%s) is active in the netlist: two drivers on DIV_ctrl.\n"
            "  Use force=0: at kw=0 the SDM gives the same DIV_ctrl = [1, 0] (checked by the owner, SSC corner, 3 us)." % sdm_inst[0])
    if force == 0 and not sdm_inst:
        die("force=0 but no %s instance in the netlist (spice_ignore on the SDM?). Use force=1 in that case." % SDM_CELL)
    if a.mode == "frac" and force == 1:
        die("mode=frac needs force=0")
    sets["force"] = str(force)
    done = set()
    for i, l in enumerate(lines):
        if l.lower().startswith(".param"):
            for k, v in sets.items():
                pat = re.compile(r"(?<=[\s])%s=\S+" % re.escape(k), re.I)
                if pat.search(l):
                    l = pat.sub("%s=%s" % (k, v), l)
                    done.add(k)
            lines[i] = l
    missing = set(sets) - done
    if missing:
        die("these parameters are not .param lines in the COMMANDS block: %s\n"
            "  (use the block from docs/noise_tb_COMMANDS.txt)" % ", ".join(sorted(missing)))
    if not any(re.match(r"\s*\.if\s*\(\s*force\s*==\s*1\s*\)", l, re.I) for l in lines):
        die("no '.if (force == 1)' around Vd0/Vd1 in the COMMANDS block (use docs/noise_tb_COMMANDS.txt)")

    # corner
    nlib = 0
    for i, l in enumerate(lines):
        m = re.match(r"(\s*\.lib\s+\S*sky130\.lib\.spice\s+)(\S+)(.*)$", l, re.I)
        if m:
            lines[i] = m.group(1) + a.corner + m.group(3)
            nlib += 1
    if nlib == 0:
        die("no '.lib .../sky130.lib.spice <corner>' line found (place the sky130 corner symbol in the testbench)")

    # post-processing is done by run_noise.sh: switch off python calls inside .control
    for i, l in enumerate(lines):
        if re.match(r"\s*shell\s+python", l, re.I):
            lines[i] = "* " + l.strip() + "   (disabled by noise_netlist_patch.py)"

    extra = []
    if a.option:
        extra.append(".option " + a.option)
    if a.threads:
        for i, l in enumerate(lines):
            if re.match(r"\s*set\s+num_threads\s*=", l, re.I):
                lines[i] = "  set num_threads=%s" % a.threads
    if extra:
        j = next(i for i, l in enumerate(lines) if l.strip().lower() == ".control")
        lines[j:j] = extra

    raws = [m.group(1) for l in lines for m in [re.match(r"\s*write\s+(\S+\.raw)", l, re.I)] if m]
    if not raws:
        die("no 'write <file>.raw' line inside .control")
    if not any(re.match(r"\s*echo\s+.*run_params\.txt", l, re.I) for l in lines):
        die("the COMMANDS block does not write run_params.txt (use the block from docs/noise_tb_COMMANDS.txt)")
    open(a.out, "w").write("\n".join(lines) + "\n")
    print("RAW=%s" % raws[0])
    print("SDM=%s, force=%d (%s)" % (sdm_inst[0] if sdm_inst else "not in netlist", force,
          "Vd0/Vd1 drive DIV_ctrl" if force else "SDM drives DIV_ctrl"))


if __name__ == "__main__":
    main()
