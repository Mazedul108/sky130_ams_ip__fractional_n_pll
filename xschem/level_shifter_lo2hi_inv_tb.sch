v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 170 -850 970 -450 {flags=graph
y1=-0.036
y2=3.4
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=3e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=out
color=7
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 170 -430 970 -30 {flags=graph
y1=-0.036
y2=3.4
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=3e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=in
color=7
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 170 -10 970 390 {flags=graph
y1=-0.036
y2=3.4
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=3e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=dvdd
color=7
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 170 410 970 810 {flags=graph
y1=-0.036
y2=3.4
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=3e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=avdd
color=7
dataset=-1
unitx=1
logx=0
logy=0
}
N -290 -50 -250 -50 {lab=out}
N -250 -50 -250 -40 {lab=out}
N -250 20 -250 40 {lab=0}
N -830 60 -830 90 {lab=0}
N -830 90 -770 90 {lab=0}
N -770 90 -670 90 {lab=0}
N -670 60 -670 90 {lab=0}
N -710 60 -710 90 {lab=0}
N -750 60 -750 90 {lab=0}
N -790 60 -790 90 {lab=0}
N -830 -50 -830 0 {lab=DVDD}
N -790 -50 -790 0 {lab=DVSS}
N -750 -50 -750 0 {lab=AVDD}
N -710 -50 -710 0 {lab=AVSS}
N -670 -50 -670 0 {lab=in}
N -550 -40 -490 -40 {lab=DVSS}
N -550 -60 -490 -60 {lab=DVDD}
N -550 -100 -490 -100 {lab=in}
N -290 -120 -230 -120 {lab=AVDD}
N -290 -100 -230 -100 {lab=AVSS}
C {capa.sym} -250 -10 0 0 {name=C1
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {vsource.sym} -830 30 0 0 {name=V1 value=1.8 savecurrent=false}
C {vsource.sym} -790 30 0 0 {name=V2 value=0 savecurrent=false}
C {vsource.sym} -750 30 0 0 {name=V3 value=3.3 savecurrent=false}
C {vsource.sym} -710 30 0 0 {name=V4 value=0 savecurrent=false}
C {vsource.sym} -670 30 0 0 {name=V5 value="pulse(0 1.8 100n 100p 100p 49.9n 100n 0)" savecurrent=false}
C {gnd.sym} -770 90 0 0 {name=l1 lab=0}
C {lab_wire.sym} -540 -100 0 0 {name=p1 sig_type=std_logic lab=in}
C {lab_wire.sym} -540 -60 0 0 {name=p2 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -540 -40 2 1 {name=p3 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -270 -120 0 1 {name=p4 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -270 -100 2 0 {name=p5 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -270 -50 0 1 {name=p6 sig_type=std_logic lab=out}
C {lab_wire.sym} -670 -30 0 0 {name=p7 sig_type=std_logic lab=in}
C {lab_wire.sym} -830 -40 3 1 {name=p8 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -790 -40 3 1 {name=p9 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -750 -40 3 1 {name=p10 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -710 -40 3 1 {name=p11 sig_type=std_logic lab=AVSS}
C {code.sym} -890 -250 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -740 -370 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
*.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
*.include level_shifter_lo2hi_tb.save
.control
  save all
  op
  tran 0.5n 300n
  write level_shifter_lo2hi_inv_tb.raw
.endc
"}
C {gnd.sym} -250 40 0 0 {name=l2 lab=0}
C {launcher.sym} -70 -480 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/level_shifter_lo2hi_inv_tb.raw tran"
}
C {xschem/level_shifter_lo2hi_inv.sym} -390 -80 0 0 {name=x1}
