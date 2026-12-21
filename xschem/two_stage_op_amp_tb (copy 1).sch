v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 290 -980 1090 -580 {flags=graph
y1=-370
y2=-0.014
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x1=0
x2=10
divx=5
subdivx=8
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=1
logy=0
color=8
node=re(lp_deg)}
B 2 290 -560 1090 -160 {flags=graph
y1=0
y2=180
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1
x2=1e+10
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="ph(gain_db)
ph(phase_deg)
ph(frequency)"
color="12 8 10"
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 290 -130 1090 270 {flags=graph
y1=0
y2=0.01
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1
x2=1e+10
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="im(phase_deg)
im(gain_db)
im(frequency)"
color="10 6 7"
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 290 -1400 1090 -1000 {flags=graph
y1=-46
y2=74
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x1=0
x2=10
divx=5
subdivx=8
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=1
logy=0
color=8
node=re(lg_db)}
N -110 -40 -40 -40 {lab=vinp}
N -110 20 -40 20 {lab=vinn}
N -0 -110 -0 -80 {lab=IDC}
N -60 -110 -0 -110 {lab=IDC}
N 40 -110 40 -80 {lab=AVDD}
N 40 50 40 80 {lab=AVSS}
N 120 -10 160 -10 {lab=vout}
N -450 100 -450 140 {lab=IDC}
N -450 -20 -450 40 {lab=AVDD}
N -390 -20 -390 40 {lab=vinp}
N -390 100 -390 140 {lab=0}
N -290 -20 -290 40 {lab=AVDD}
N -290 100 -290 140 {lab=0}
N -240 -20 -240 40 {lab=AVSS}
N -240 100 -240 140 {lab=0}
N -390 140 -340 140 {lab=0}
N -340 140 -290 140 {lab=0}
N -290 140 -240 140 {lab=0}
N 160 -10 160 20 {lab=vout}
N 160 80 160 120 {lab=0}
N -110 140 -30 140 {lab=vinn}
N -110 20 -110 140 {lab=vinn}
N 30 140 230 140 {lab=vout}
N 230 -10 230 140 {lab=vout}
N 160 -10 230 -10 {lab=vout}
C {xschem/two_stage_op_amp.sym} 40 -10 0 0 {name=x1}
C {vsource.sym} -390 70 0 0 {name=V1 value="dc 1.65 ac 0" savecurrent=false}
C {vsource.sym} -290 70 0 0 {name=V3 value=3.3 savecurrent=false}
C {vsource.sym} -240 70 0 0 {name=V4 value=0 savecurrent=false}
C {isource.sym} -450 70 0 0 {name=I0 value=20u}
C {lab_wire.sym} -450 130 0 0 {name=p1 sig_type=std_logic lab=IDC}
C {lab_wire.sym} -390 -10 0 0 {name=p2 sig_type=std_logic lab=vinp}
C {lab_wire.sym} -290 -10 0 0 {name=p4 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -240 -10 0 0 {name=p5 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -40 -110 0 0 {name=p6 sig_type=std_logic lab=IDC}
C {lab_wire.sym} -90 -40 0 0 {name=p7 sig_type=std_logic lab=vinp}
C {lab_wire.sym} 40 -100 0 1 {name=p9 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 40 70 0 0 {name=p10 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} 150 -10 0 1 {name=p11 sig_type=std_logic lab=vout}
C {gnd.sym} -370 140 0 0 {name=l1 lab=0}
C {lab_wire.sym} -450 -10 0 0 {name=p12 sig_type=std_logic lab=AVDD}
C {capa.sym} 160 50 0 0 {name=C1
m=1
value=2p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 160 120 0 0 {name=l2 lab=0}
C {devices/code_shown.sym} -681.25 -911.25 0 0 {name=COMMANDS1
simulator=ngspice
only_toplevel=false
value="
*.param vdd=1.8
*.param vdd1= 1.8
*.param vcm=0.9
*.include two_stage_op_amp_tb.save

*.options savecurrents
.control
  save all
  op
  ac dec 50 1 10G
  *let gain_db = real(vdb(vout))
  *let phase_deg = real(unwrap(phase(vout))*180/pi)
  *meas ac dcgain max gain_db
  *let target = dcgain - 3
  *meas ac bw_3db when gain_db=$&target fall=1
  *meas ac ugb when gain_db=0 fall=1
  *meas ac ph_at_ugb find phase_deg at=ugb
  *let pm = 180 + ph_at_ugb
  *echo PM = $&pm

  let loop_gain = -v(vout)/v(vinn)
  let lg_db = db(loop_gain)
  let lp_deg = unwrap(ph(loop_gain))*180/pi
  meas ac dcgain max lg_db
  let target = dcgain - 3
  meas ac bw_3db when lg_db=$&target fall=1
  meas ac ugb when lg_db=0 fall=1
  meas ac ph_at_ugb find lp_deg at=ugb
  let pm = 180 + ph_at_ugb
  echo PM = $&pm
  write two_stage_op_amp_tb.raw lg_db lp_deg
  *write two_stage_op_amp_tb.raw v(vout) gain_db phase_deg
.endc
"}
C {devices/code.sym} -710 0 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {launcher.sym} 50 -660 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/two_stage_op_amp_tb.raw ac"
}
C {vsource.sym} 0 140 3 0 {name=V5 value="dc 0 ac 1" savecurrent=false}
C {lab_wire.sym} -100 20 0 0 {name=p3 sig_type=std_logic lab=vinn}
