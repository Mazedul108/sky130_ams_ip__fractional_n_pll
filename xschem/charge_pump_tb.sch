v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 440 -870 1240 -470 {flags=graph
y1=4.2e-13
y2=5.5e-05
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=3.3
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="i(iup)
i(idn)"
color="4 8"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/charge_pump_tb_dc.raw
sim_type=dc}
B 2 440 -440 1240 -40 {flags=graph
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
sim_type=tran
rawfile=$netlist_dir/charge_pump_tb_tran.raw
y1=0
y2=2.1
x1=0
x2=1e-07
color="10 8"
node="vtest
x1.output_mirror"}
N -120 -50 -60 -50 {lab=AVSS}
N -120 40 -60 40 {lab=AVDD}
N -20 -130 -20 -90 {lab=IDC}
N 20 -130 20 -90 {lab=AVDD}
N 60 -10 110 -10 {lab=Vtest}
N 0 80 0 120 {lab=AVSS}
N -370 -50 -370 10 {lab=AVDD}
N -370 70 -370 120 {lab=0}
N -320 70 -320 120 {lab=0}
N -370 120 -320 120 {lab=0}
N -320 -50 -320 10 {lab=AVSS}
N -270 -50 -270 10 {lab=Vtest}
N -270 70 -270 120 {lab=0}
N -320 120 -270 120 {lab=0}
N -210 -50 -210 10 {lab=AVDD}
N -210 70 -210 120 {lab=IDC}
C {xschem/charge_pump.sym} 0 -10 0 0 {name=x1}
C {vsource.sym} -370 40 0 0 {name=V1 value=\{avdd\} savecurrent=false}
C {vsource.sym} -320 40 0 0 {name=V2 value=\{avss\} savecurrent=false}
C {vsource.sym} -270 40 0 0 {name=V3 value="dc \{test\} pulse(0 \{test\} 10n 100p 100p 50n 100n)" savecurrent=false}
C {isource.sym} -210 40 0 0 {name=I0 value=\{idc\}}
C {lab_wire.sym} -370 -40 0 0 {name=p1 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -320 -40 0 0 {name=p2 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -270 -40 0 0 {name=p3 sig_type=std_logic lab=Vtest}
C {lab_wire.sym} -210 -40 0 0 {name=p4 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -210 110 0 0 {name=p5 sig_type=std_logic lab=IDC}
C {lab_wire.sym} -20 -120 0 0 {name=p6 sig_type=std_logic lab=IDC}
C {lab_wire.sym} 20 -120 0 1 {name=p7 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 0 110 0 0 {name=p8 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -90 -50 0 0 {name=p9 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -90 40 0 0 {name=p10 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 90 -10 0 1 {name=p11 sig_type=std_logic lab=Vtest}
C {code.sym} -610 -200 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -650 -690 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.param avdd=3.3 avss=0 idc=20u test=1.65
.control
  .options xmu=0.495
  option gmin=1e-12 itl1=500 itl2=500 
  save all
  save @m.x1.xm3.msky130_fd_pr__pfet_g5v0d10v5[id]
  save @m.x1.xm6.msky130_fd_pr__nfet_g5v0d10v5[id]
  dc V3 0 3.3 0.01
  let iup = @m.x1.xm3.msky130_fd_pr__pfet_g5v0d10v5[id]
  let idn = @m.x1.xm6.msky130_fd_pr__nfet_g5v0d10v5[id]
  let inet = iup - idn
  write charge_pump_tb_dc.raw iup idn inet


  reset
  tran 10p 100n
  write charge_pump_tb_tran.raw v(Vtest) v(x1.output_mirror) v(x1.fb_signal)
.endc
"}
C {launcher.sym} 240 -330 0 0 {name=h5
descr="load waves_dc"
tclcommand="xschem raw_read $netlist_dir/charge_pump_tb_dc.raw dc"
}
C {launcher.sym} 240 -280 0 0 {name=h1
descr="load waves_tran"
tclcommand="xschem raw_read $netlist_dir/charge_pump_tb_tran.raw tran"
}
C {gnd.sym} -340 120 0 0 {name=l1 lab=0}
