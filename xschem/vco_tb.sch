v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 790 -810 1590 -410 {flags=graph
y1=-0.0045
y2=3.4
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.0279377e-09
x2=9.4165455e-09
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
y1=0
y2=2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.0279377e-09
x2=9.4165455e-09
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
y1=0
y2=2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.0279377e-09
x2=9.4165455e-09
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=""
color=""
dataset=-1
unitx=1
logx=0
logy=0
}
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
.param avdd=3.3 avss=0 dvdd=1.8 dvss=0 vc=0 ib=5u
.ic v(vout)=0
.control
  option gmin=1e-10 itl1=500 itl2=500
  save all
  tran 0.02n 50n
  meas tran tvco trig v(vout) val=1.65 rise=5 targ v(vout) val=1.65 rise=6
  meas tran tdv trig v(dvout) val=0.9 rise=5 targ v(dvout) val=0.9 rise=6
  meas tran ton trig v(dvout) val=0.9 rise=5 targ v(dvout) val=0.9 fall=5
  meas tran trise trig v(dvout) val=0.18 rise=5 targ v(dvout) val=1.62 rise=5
  meas tran tfall trig v(dvout) val=1.62 fall=5 targ v(dvout) val=0.18 fall=5
  meas tran tstage trig v(x1.a) val=1.65 rise=5 targ v(x1.b) val=1.65 fall=5
  meas tran tls trig v(vout) val=1.65 rise=5 targ v(dvout) val=0.9 rise=5
  meas tran vomax max v(vout) from=30n to=50n
  meas tran vomin min v(vout) from=30n to=50n
  meas tran dvmax max v(dvout) from=30n to=50n
  meas tran dvmin min v(dvout) from=30n to=50n
  meas tran vbpavg avg v(x1.vbp) from=30n to=50n
  meas tran vbnavg avg v(x1.vbn) from=30n to=50n
  meas tran iavg avg i(V1) from=30n to=50n
  meas tran idvg avg i(V3) from=30n to=50n


  let f_vco = nint(1/tvco/1e4)/100
  let f_ls = nint(1/tdv/1e4)/100
  let duty_p = nint(ton/tdv*10000)/100
  let t_rise = nint(trise*1e13)/10
  let t_fall = nint(tfall*1e13)/10
  let t_stage = nint(tstage*1e13)/10
  let t_ls = nint(tls*1e13)/10
  let v_omax = nint(vomax*1000)/1000
  let v_omin = nint(vomin*1000)/1000
  let v_dmax = nint(dvmax*1000)/1000
  let v_dmin = nint(dvmin*1000)/1000
  let v_bp = nint(vbpavg*1000)/1000
  let v_bn = nint(vbnavg*1000)/1000
  let p_uw = nint(-(iavg*3.3 + idvg*1.8)*1e7)/10


  echo VCO frequency = $&f_vco MHz > vco_results.txt
  echo Level shifter frequency = $&f_ls MHz >> vco_results.txt
  echo Duty cycle = $&duty_p % >> vco_results.txt
  echo Rise time = $&t_rise ps >> vco_results.txt
  echo Fall time = $&t_fall ps >> vco_results.txt
  echo Stage delay = $&t_stage ps >> vco_results.txt
  echo Level shifter delay = $&t_ls ps >> vco_results.txt
  echo VCO out max = $&v_omax V >> vco_results.txt
  echo VCO out min = $&v_omin V >> vco_results.txt
  echo DVOUT max = $&v_dmax V >> vco_results.txt
  echo DVOUT min = $&v_dmin V >> vco_results.txt
  echo VBP average = $&v_bp V >> vco_results.txt
  echo VBN average = $&v_bn V >> vco_results.txt
  echo Total power = $&p_uw uW >> vco_results.txt
  shell cat vco_results.txt
  write vco_tb.raw v(vout) v(dvout) v(x1.a) v(x1.b) v(x1.vbp) v(x1.vbn) v(vctrl)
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
