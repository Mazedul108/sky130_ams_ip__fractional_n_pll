#!/usr/bin/env bash
# PLL noise run: xschem netlist -> set parameters -> ngspice -> analysis -> results/noise/<tag>/
#
# usage (from anywhere):
#   scripts/run_noise.sh [key=value ...] [--bg]
#   scripts/run_noise.sh post  tag=<tag>          # analysis again on an existing run
#
# keys (default):
#   corner=tt  dvdd=1.8  avdd=3.3  temp=27  nw=27  kw=0  mode=auto (kw=0 -> int, kw>0 -> frac)  nz=1 (0 = noise off)
#   force=0    (0: SDM drives DIV_ctrl, 1: Vd0/Vd1 drive it, only if the SDM has spice_ignore)
#   tstop=100u tstart=30u  threads=4  opt=  (extra .option, e.g. opt=method=gear)
#   src=batch  (batch = netlist with xschem in batch mode, gui = use the netlist made by the
#               xschem Netlist button in ~/.xschem/simulations)
#   tag=<name> (default: <corner>_<dvdd>_<avdd>_<temp>C_nw<nw>_kw<kw>_nz<nz>)
#   --bg       run in the background (survives closing the terminal), log in sim/noise/<tag>/run.log
#
# examples:
#   scripts/run_noise.sh nz=0 tstop=35u                    # quick check, noise off
#   scripts/run_noise.sh --bg                              # full 100 us TT run, noise on
#   scripts/run_noise.sh corner=ss dvdd=1.62 avdd=3.0 temp=-40 --bg
#   scripts/run_noise.sh kw=1024 --bg                      # fractional (mode chosen from kw)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TB=fractional_pll_top_tb_noise
corner=tt dvdd=1.8 avdd=3.3 temp=27 nw=27 kw=0 mode=auto nz=1 tstop=100u tstart=30u force=0
threads=4 opt="" src=batch tag="" bg=0 action=run

for a in "$@"; do
  case "$a" in
    --bg) bg=1 ;;
    post) action=post ;;
    *=*) k="${a%%=*}"; v="${a#*=}"
         case "$k" in
           corner|dvdd|avdd|temp|nw|kw|mode|nz|tstop|tstart|force|threads|opt|src|tag) printf -v "$k" '%s' "$v" ;;
           *) echo "unknown key: $k (see the top of $0)"; exit 1 ;;
         esac ;;
    *) echo "unknown argument: $a"; exit 1 ;;
  esac
done
if [ "$mode" = auto ]; then if [ "$kw" = 0 ]; then mode=int; else mode=frac; fi; fi   # kw=0 -> integer, kw>0 -> fractional
[ "$mode" = int ] || [ "$mode" = frac ] || { echo "mode must be int or frac"; exit 1; }
v2t() { echo "$1" | sed 's/^-/m/; s/\./p/'; }          # 1.8 -> 1p8, -40 -> m40
dfmt() { printf '%.2f' "$1" | sed 's/\./p/'; }          # 1.8 -> 1p80
[ -n "$tag" ] || tag="${corner}_$(dfmt "$dvdd")_$(dfmt "$avdd")_$(v2t "$temp")C_nw${nw}_kw${kw}_nz$(v2t "$nz")"
SIM="$ROOT/sim/noise/$tag"
RES="$ROOT/results/noise/$tag"
mkdir -p "$SIM"

if [ "$bg" = 1 ]; then
  args=(); for a in "$@"; do [ "$a" = --bg ] || args+=("$a"); done
  nohup "$0" "${args[@]+"${args[@]}"}" tag="$tag" > "$SIM/run.log" 2>&1 &
  echo "Started in background, PID $!"
  echo "  watch progress : tail -f $SIM/run.log"
  echo "  stop it        : kill $!"
  echo "  results go to  : $RES/"
  exit 0
fi

post() {
  local raw="$1"
  echo "[4/4] analysis -> $RES"
  mkdir -p "$RES"
  python3 "$ROOT/scripts/pll_noise_post.py" "$SIM/$raw" --params "$SIM/run_params.txt" --outdir "$RES" \
      --tag "$tag" --log "$SIM/ngspice.log" --meta corner="$corner" mode="$mode" src="$src"
  [ -f "$SIM/$TB.spice" ] && cp "$SIM/$TB.spice" "$RES/netlist.spice"
  [ -f "$SIM/ngspice.log" ] && tail -n 150 "$SIM/ngspice.log" > "$RES/ngspice_log_tail.txt"
  python3 "$ROOT/scripts/noise_index.py" "$ROOT/results/noise"
  ln -sfn "$SIM" "$ROOT/sim/noise/latest"
  echo "Done. Summary: $RES/summary.md   Waveforms in xschem: $SIM/$raw"
}

if [ "$action" = post ]; then
  raw=$(sed -n 's/^RAW=//p' "$SIM/patch_info.txt" 2>/dev/null || true)
  [ -n "$raw" ] || raw="$TB.raw"
  [ -f "$SIM/meta.txt" ] && . "$SIM/meta.txt"
  post "$raw"; exit 0
fi

echo "=== $tag   (started $(date '+%Y-%m-%d %H:%M:%S'))"
export PDK_ROOT="${PDK_ROOT:-/foss/pdks}"
export PDK=sky130A
# ---- 1. netlist
if [ "$src" = gui ]; then
  G="$HOME/.xschem/simulations/$TB.spice"
  [ -f "$G" ] || { echo "ERROR: $G not found. Open $TB.sch in xschem and press Netlist first."; exit 1; }
  echo "[1/4] netlist from the xschem GUI: $G"
  cp "$G" "$SIM/${TB}_xschem.spice"
else
  echo "[1/4] xschem batch netlist"
  ( cd "$ROOT/xschem" && PLL_XSCHEM_DIR="$ROOT/xschem" xschem --rcfile "$ROOT/scripts/xschemrc_batch" \
      -n -s -q -x -r -o "$SIM" -N "${TB}_xschem.spice" "$TB.sch" ) > "$SIM/xschem.log" 2>&1 || true
  if ! grep -qi '^\.end' "$SIM/${TB}_xschem.spice" 2>/dev/null; then
    echo "ERROR: xschem batch netlisting failed, see $SIM/xschem.log"
    echo "  Workaround: open $TB.sch in xschem, press Netlist, then run again with src=gui"
    exit 1
  fi
  if grep -qi "symbol not found" "$SIM/xschem.log"; then
    grep -i "symbol not found" "$SIM/xschem.log" | sort -u
    echo "ERROR: xschem could not find symbols, the netlist is incomplete. Workaround: Netlist in the GUI, run again with src=gui"
    exit 1
  fi
  grep -iE "error|undriven" "$SIM/xschem.log" | head -20 || true
fi
# ---- 2. parameters
echo "[2/4] set parameters: corner=$corner dvdd=$dvdd avdd=$avdd temp=$temp nw=$nw kw=$kw mode=$mode nz=$nz tstop=$tstop"
python3 "$ROOT/scripts/noise_netlist_patch.py" "$SIM/${TB}_xschem.spice" "$SIM/$TB.spice" \
    --mode "$mode" --corner "$corner" --threads "$threads" ${opt:+--option "$opt"} \
    --set dvdd="$dvdd" avdd="$avdd" tempv="$temp" nw="$nw" kw="$kw" force="$force" nz="$nz" tstop="$tstop" tstart="$tstart" \
    > "$SIM/patch_info.txt"
cat "$SIM/patch_info.txt"
raw=$(sed -n 's/^RAW=//p' "$SIM/patch_info.txt")
printf 'corner=%s\nmode=%s\nsrc=%s\n' "$corner" "$mode" "$src" > "$SIM/meta.txt"
# ---- 3. simulation
echo "[3/4] ngspice (this can take hours for 100 us), log: $SIM/ngspice.log"
rm -f "$SIM/$raw" "$SIM/run_params.txt"
t_start=$(date +%s)
( cd "$SIM" && ngspice -b -o ngspice.log "$TB.spice" ) || true
echo "      ngspice finished after $(( ($(date +%s) - t_start) / 60 )) min"
if grep -qiE "aborted|timestep too small" "$SIM/ngspice.log"; then
  echo "WARNING: ngspice aborted. Results are marked NOT VALID where needed."
  grep -iE "timestep too small" "$SIM/ngspice.log" | head -3 || true
fi
[ -f "$SIM/$raw" ] || { echo "ERROR: $SIM/$raw was not written, see $SIM/ngspice.log"; tail -30 "$SIM/ngspice.log"; exit 1; }
# ---- 4. analysis
post "$raw"
