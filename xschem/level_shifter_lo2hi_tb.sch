v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 560 -770 1360 -370 {flags=graph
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
B 2 560 -350 1360 50 {flags=graph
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
B 2 560 70 1360 470 {flags=graph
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
B 2 560 490 1360 890 {flags=graph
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
N 100 30 140 30 {lab=out}
N 140 30 140 40 {lab=out}
N 140 100 140 120 {lab=0}
N -440 140 -440 170 {lab=0}
N -440 170 -380 170 {lab=0}
N -380 170 -280 170 {lab=0}
N -280 140 -280 170 {lab=0}
N -320 140 -320 170 {lab=0}
N -360 140 -360 170 {lab=0}
N -400 140 -400 170 {lab=0}
N -440 30 -440 80 {lab=DVDD}
N -400 30 -400 80 {lab=DVSS}
N -360 30 -360 80 {lab=AVDD}
N -320 30 -320 80 {lab=AVSS}
N -280 30 -280 80 {lab=in}
N -160 40 -100 40 {lab=DVSS}
N -160 20 -100 20 {lab=DVDD}
N -160 -20 -100 -20 {lab=in}
N 100 -40 160 -40 {lab=AVDD}
N 100 -20 160 -20 {lab=AVSS}
C {xschem/level_shifter_lo2hi.sym} 0 0 0 0 {name=x1}
C {capa.sym} 140 70 0 0 {name=C1
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {vsource.sym} -440 110 0 0 {name=V1 value=1.8 savecurrent=false}
C {vsource.sym} -400 110 0 0 {name=V2 value=0 savecurrent=false}
C {vsource.sym} -360 110 0 0 {name=V3 value=3.3 savecurrent=false}
C {vsource.sym} -320 110 0 0 {name=V4 value=0 savecurrent=false}
C {vsource.sym} -280 110 0 0 {name=V5 value="pulse(0 1.8 100n 100p 100p 49.9n 100n 0)" savecurrent=false}
C {gnd.sym} -380 170 0 0 {name=l1 lab=0}
C {lab_wire.sym} -150 -20 0 0 {name=p1 sig_type=std_logic lab=in}
C {lab_wire.sym} -150 20 0 0 {name=p2 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -150 40 2 1 {name=p3 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 120 -40 0 1 {name=p4 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 120 -20 2 0 {name=p5 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} 120 30 0 1 {name=p6 sig_type=std_logic lab=out}
C {lab_wire.sym} -280 50 0 0 {name=p7 sig_type=std_logic lab=in}
C {lab_wire.sym} -440 40 3 1 {name=p8 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -400 40 3 1 {name=p9 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -360 40 3 1 {name=p10 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -320 40 3 1 {name=p11 sig_type=std_logic lab=AVSS}
C {code.sym} -500 -170 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -350 -290 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
*.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
*.include level_shifter_lo2hi_tb.save
.control
  save all
  op
  tran 0.5n 300n
  write level_shifter_lo2hi_tb.raw
.endc
"}
C {gnd.sym} 140 120 0 0 {name=l2 lab=0}
C {launcher.sym} 320 -400 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/level_shifter_lo2hi_tb.raw tran"
}
