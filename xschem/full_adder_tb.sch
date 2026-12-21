v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 280 -960 1080 -560 {flags=graph
y1=0
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=8e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color=7
node=b}
B 2 280 -530 1080 -130 {flags=graph
y1=-0.13
y2=1.9
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=8e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color=8
node=sum}
B 2 280 -1370 1080 -970 {flags=graph
y1=0
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=8e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color=6
node=a}
B 2 280 -110 1080 290 {flags=graph
y1=-0.059
y2=1.9
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=8e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color=10
node=c_out}
B 2 1120 -960 1920 -560 {flags=graph
y1=0
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=8e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color="7 10"
node=b}
N -80 0 10 0 {lab=A}
N -80 80 10 80 {lab=B}
N 70 100 70 120 {lab=C_out}
N 70 120 200 120 {lab=C_out}
N 130 40 200 40 {lab=SUM}
N 70 -60 70 -20 {lab=C_in}
N 0 -60 70 -60 {lab=C_in}
N -410 110 -410 150 {lab=0}
N -410 150 -380 150 {lab=0}
N -380 150 -290 150 {lab=0}
N -290 110 -290 150 {lab=0}
N -350 110 -350 150 {lab=0}
N -410 -20 -410 50 {lab=A}
N -350 -20 -350 50 {lab=B}
N -290 -20 -290 50 {lab=C_in}
C {xschem/full_adder.sym} 90 40 0 0 {name=x1}
C {vsource.sym} -410 80 0 0 {name=V1 value="PULSE(\{dvss\} \{dvdd\} 0 100p 100p 10n 20n)" savecurrent=false}
C {vsource.sym} -350 80 0 0 {name=V2 value="PULSE(\{dvss\} \{dvdd\} 0 100p 100p 20n 40n)" savecurrent=false}
C {vsource.sym} -290 80 0 0 {name=V3 value="PULSE(\{dvss\} \{dvdd\} 0 100p 100p 40n 80n)" savecurrent=false}
C {gnd.sym} -380 150 0 0 {name=l1 lab=0}
C {lab_wire.sym} -410 0 0 0 {name=p1 sig_type=std_logic lab=A}
C {lab_wire.sym} -350 0 0 0 {name=p2 sig_type=std_logic lab=B}
C {lab_wire.sym} -290 0 0 0 {name=p3 sig_type=std_logic lab=C_in}
C {lab_wire.sym} -40 0 0 0 {name=p6 sig_type=std_logic lab=A}
C {lab_wire.sym} -40 80 0 0 {name=p7 sig_type=std_logic lab=B}
C {lab_wire.sym} 40 -60 0 0 {name=p8 sig_type=std_logic lab=C_in}
C {lab_wire.sym} 170 40 0 1 {name=p9 sig_type=std_logic lab=SUM}
C {lab_wire.sym} 190 120 0 0 {name=p10 sig_type=std_logic lab=C_out}
C {code.sym} -435 -210 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -760 -765 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.param dvdd=1.8
.param dvss=0

.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice

.global VPWR VGND VPB VNB

Vpwr VPWR 0 \{dvdd\}
Vpb  VPB  0 \{dvdd\}
Vgnd VGND 0 \{dvss\}
Vnb  VNB  0 \{dvss\}

CL1 SUM   0 10f
CL2 C_out 0 10f

.control
  save all
  tran 100p 80n
  write full_adder_tb.raw
.endc
"}
C {launcher.sym} 100 -410 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/full_adder_tb.raw tran"
}
