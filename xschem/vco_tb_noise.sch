v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 790 -810 1590 -410 {flags=graph
y1=-0.50755187
y2=4.470318
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=7.2797368e+09
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="vout
x1.a
x1.b"
color="4 8 7"
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 790 -390 1590 10 {flags=graph
y1=-0.65459659
y2=2.530453
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=7.2797368e+09
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=dvout
color=20
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 790 40 1590 440 {flags=graph
y1=-150
y2=-89
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x1=6.1528505
x2=8.5610905
divx=5
subdivx=8
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="pn_vout_dbc
pn_dvout_dbc"
color="4 7"
dataset=-1
unitx=1
logx=1
logy=0
sim_type=dc}
B 2 1640 40 2440 440 {flags=graph
y1=-150
y2=0.14
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x1=0
x2=7.2797368e+09
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color="8 7"
node="spec_dvout_dbv
spec_vout_dbv"}
N -150 -150 -150 -100 {lab=AVDD}
N -260 0 -200 -0 {lab=vctrl}
N -120 60 -120 110 {lab=AVSS}
N -40 -20 50 -20 {lab=vout}
N 0 -80 50 -80 {lab=AVDD}
N 110 -150 110 -100 {lab=AVSS}
N 110 20 110 70 {lab=DVSS}
N 210 -40 260 -40 {lab=dvout}
N -90 -150 -90 -100 {lab=iref}
N -780 -20 -780 80 {lab=AVDD}
N -780 140 -780 220 {lab=iref}
N -700 140 -700 220 {lab=0}
N -700 -20 -700 80 {lab=AVDD}
N -630 -20 -630 80 {lab=AVSS}
N -570 -20 -570 80 {lab=DVDD}
N -500 -20 -500 80 {lab=DVSS}
N -440 -20 -440 80 {lab=vctrl}
N -440 140 -440 220 {lab=0}
N -500 140 -500 220 {lab=0}
N -570 140 -570 220 {lab=0}
N -630 140 -630 220 {lab=0}
N -700 220 -630 220 {lab=0}
N -630 220 -570 220 {lab=0}
N -570 220 -500 220 {lab=0}
N -500 220 -440 220 {lab=0}
N 150 20 150 70 {lab=DVDD}
N 260 -40 270 -40 {lab=dvout}
N 270 -40 270 -20 {lab=dvout}
N 270 40 270 80 {lab=0}
C {xschem/vco_ring_analog.sym} -120 -20 0 0 {name=x1}
C {xschem/buffer_level_shifter.sym} 130 -40 0 0 {name=x2}
C {vsource.sym} -700 110 0 0 {name=V1 value=\{avdd\} savecurrent=false}
C {vsource.sym} -630 110 0 0 {name=V2 value=\{avss\} savecurrent=false}
C {vsource.sym} -570 110 0 0 {name=V3 value=\{dvdd\} savecurrent=false}
C {vsource.sym} -500 110 0 0 {name=V4 value=\{dvss\} savecurrent=false}
C {vsource.sym} -440 110 0 0 {name=V5 value=\{vc\} savecurrent=false}
C {isource.sym} -780 110 0 0 {name=I0 value=\{ib\}}
C {gnd.sym} -600 220 0 0 {name=l1 lab=0}
C {lab_wire.sym} -240 0 0 0 {name=p1 sig_type=std_logic lab=vctrl}
C {lab_wire.sym} -700 10 3 1 {name=p2 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -630 10 3 1 {name=p3 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -570 10 3 1 {name=p4 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -500 10 3 1 {name=p5 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -440 10 3 1 {name=p6 sig_type=std_logic lab=vctrl}
C {lab_wire.sym} -780 10 3 1 {name=p7 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -780 210 3 1 {name=p8 sig_type=std_logic lab=iref}
C {lab_wire.sym} -150 -120 3 1 {name=p9 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -120 90 3 0 {name=p10 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -90 -130 3 1 {name=p11 sig_type=std_logic lab=iref}
C {lab_wire.sym} 30 -80 0 0 {name=p12 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 110 -120 3 1 {name=p13 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} 150 50 1 1 {name=p14 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 110 50 3 0 {name=p15 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 10 -20 0 0 {name=p16 sig_type=std_logic lab=vout}
C {sky130_fd_pr/cap_mim_m3_1.sym} 270 10 0 0 {name=C1 model=cap_mim_m3_1 W=1 L=1 MF=5 spiceprefix=X}
C {gnd.sym} 270 80 0 0 {name=l2 lab=0}
C {code_shown.sym} -310 230 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.param avdd=3.3 avss=0 dvdd=1.8 dvss=0 vc=2 ib=5u ina=0.4u
.ic v(vout)=0
In1 0 x1.a dc 0 trnoise(\{ina\} 20p 0 0 0)
In2 0 x1.b dc 0 trnoise(\{ina\} 20p 0 0 0)
In3 0 vout dc 0 trnoise(\{ina\} 20p 0 0 0)
.control
  option gmin=1e-10 itl1=500 itl2=500
  set wr_singlescale
  set wr_vecnames
  save v(vout) v(dvout) v(x1.a) v(x1.b)
  tran 20p 4u 0 20p
  wrdata vco_noise.txt v(vout) v(dvout)
  write vco_noise_tran.raw v(vout) v(dvout) v(x1.a) v(x1.b)
  shell python3 /headless/.xschem/simulations/vco_noise_post.py vco_noise.txt 200 1.65 0.9 20e-12
  load vco_pn.raw
  write vco_pn_b.raw all
  load vco_jit.raw
  write vco_jit_b.raw all
  load vco_spec.raw
  write vco_spec_b.raw all
.endc
"}
C {code.sym} -620 -250 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {launcher.sym} 610 -420 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/vco_tb.raw tran"
}
C {lab_pin.sym} 250 -40 1 0 {name=p17 sig_type=std_logic lab=dvout}
C {launcher.sym} 610 -210 0 0 {name=h2
descr="show result"
tclcommand="textwindow $netlist_dir/vco_results.txt"
}
C {launcher.sym} 510 -90 0 0 {name=h1
descr="load TRAN waves"
tclcommand="xschem raw_read $netlist_dir/vco_noise_tran.raw tran"}
C {launcher.sym} 520 -20 0 0 {name=h3
descr="load PHASE NOISE"
tclcommand="xschem raw_read $netlist_dir/vco_pn_b.raw dc"
}
C {launcher.sym} 510 40 0 0 {name=h8
descr="load SPECTRUM"
tclcommand="xschem raw_read $netlist_dir/vco_spec_b.raw dc"
}
C {launcher.sym} 510 130 0 0 {name=h9
descr="show noise results"
tclcommand="textwindow $netlist_dir/jitter_results.txt"}
