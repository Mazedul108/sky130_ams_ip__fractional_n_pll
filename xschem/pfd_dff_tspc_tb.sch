v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 880 -1280 1680 -880 {flags=graph
y1=0
y2=2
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
node=ref
color=4
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 880 -830 1680 -430 {flags=graph
y1=0
y2=2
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
node=fb
color=4
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 880 -370 1680 30 {flags=graph
y1=-0.089
y2=1.9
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
dataset=-1
unitx=1
logx=0
logy=0
color=4
node=up}
B 2 880 70 1680 470 {flags=graph
y1=-0.12
y2=1.9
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
dataset=-1
unitx=1
logx=0
logy=0
color=4
node=dn}
P 4 1 130 -370 {}
N 330 -540 330 -490 {lab=DVDD}
N 160 -450 230 -450 {lab=ref}
N 160 -330 230 -330 {lab=fb}
N 330 -290 330 -240 {lab=DVSS}
N 430 -340 500 -340 {lab=Dn}
N 430 -440 500 -440 {lab=Up}
N -120 -460 -120 -400 {lab=ref}
N -120 -340 -120 -300 {lab=0}
N -70 -460 -70 -400 {lab=fb}
N -10 -460 -10 -400 {lab=DVDD}
N 50 -460 50 -400 {lab=DVSS}
N -10 -340 -10 -300 {lab=0}
N -70 -340 -70 -300 {lab=0}
N -120 -300 -120 -280 {lab=0}
N -120 -280 -40 -280 {lab=0}
N -40 -280 50 -280 {lab=0}
N 50 -340 50 -280 {lab=0}
N -10 -300 -10 -280 {lab=0}
N -70 -300 -70 -280 {lab=0}
N 500 -440 580 -440 {lab=Up}
N 500 -340 640 -340 {lab=Dn}
N 640 -440 640 -340 {lab=Dn}
N 640 -440 660 -440 {lab=Dn}
N 580 -380 580 -310 {lab=0}
N 580 -310 660 -310 {lab=0}
N 660 -380 660 -310 {lab=0}
C {xschem/pfd_dff_tspc.sym} 330 -390 0 0 {name=x1}
C {vsource.sym} -120 -370 0 0 {name=V1 value="pulse(0 1.8 100n 100p 100p 49.9n 100n 0)" savecurrent=false}
C {vsource.sym} -70 -370 0 0 {name=V2 value="pulse(0 1.8 5n 100p 100p 49.9n 100n 0)" savecurrent=false}
C {vsource.sym} -10 -370 0 0 {name=V3 value=1.8 savecurrent=false}
C {vsource.sym} 50 -370 0 0 {name=V4 value=0 savecurrent=false}
C {gnd.sym} -40 -280 0 0 {name=l3 lab=0}
C {lab_wire.sym} -120 -440 0 0 {name=p1 sig_type=std_logic lab=ref}
C {lab_wire.sym} -70 -440 0 0 {name=p2 sig_type=std_logic lab=fb}
C {lab_wire.sym} -10 -440 0 0 {name=p3 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 50 -440 0 0 {name=p4 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 330 -250 0 0 {name=p5 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 330 -530 0 0 {name=p6 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 170 -330 0 0 {name=p7 sig_type=std_logic lab=fb}
C {lab_wire.sym} 170 -450 0 0 {name=p8 sig_type=std_logic lab=ref}
C {code.sym} -140 -600 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -140 -880 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
*.include pfd_dff_tspc_tb.save
.control
  save all
  op
  tran 0.5n 300n
  write pfd_dff_tspc_tb.raw
.endc
"}
C {launcher.sym} 540 -260 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/pfd_dff_tspc_tb.raw tran"
}
C {lab_wire.sym} 470 -440 1 0 {name=p9 sig_type=std_logic lab=Up}
C {lab_wire.sym} 480 -340 1 0 {name=p10 sig_type=std_logic lab=Dn}
C {capa.sym} 580 -410 0 0 {name=C1
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 660 -410 0 0 {name=C2
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 620 -310 0 0 {name=l1 lab=0}
