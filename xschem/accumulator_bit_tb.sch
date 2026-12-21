v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 210 -620 1010 -220 {flags=graph
y1=0
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=1.2e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color=1
node=clk}
B 2 210 -1060 1010 -660 {flags=graph
y1=0
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=1.2e-06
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
node=c_in}
B 2 210 -200 1010 200 {flags=graph
y1=-0.18
y2=2.1
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=1.2e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color=20
node=c_out}
B 2 210 -1480 1010 -1080 {flags=graph
y1=0
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=1.2e-06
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
node=k_in}
B 2 210 220 1010 620 {flags=graph
y1=-0.06
y2=2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=1.2e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color=20
node=q_out}
N -260 100 -260 140 {lab=0}
N -310 140 -260 140 {lab=0}
N -310 100 -310 140 {lab=0}
N -260 140 -210 140 {lab=0}
N -210 100 -210 140 {lab=0}
N -210 140 -150 140 {lab=0}
N -150 100 -150 140 {lab=0}
N -360 100 -360 140 {lab=0}
N -360 140 -310 140 {lab=0}
N -360 -10 -360 40 {lab=C_in}
N -310 -10 -310 40 {lab=K_in}
N -260 -10 -260 40 {lab=CLK}
N -210 -10 -210 40 {lab=DVDD}
N -150 -10 -150 40 {lab=DVSS}
N -60 -60 -0 -60 {lab=C_in}
N -60 -30 -0 -30 {lab=K_in}
N -60 0 -0 -0 {lab=CLK}
N 60 30 60 70 {lab=DVSS}
N 60 -140 60 -90 {lab=DVDD}
N 120 -60 170 -60 {lab=C_out}
N 120 -0 170 0 {lab=Q_out}
C {xschem/accumulator_bit.sym} 60 -30 0 0 {name=x1}
C {vsource.sym} -360 70 0 0 {name=V1 value="pulse(0 \{dvdd\} \{tclk\} \{tr\} \{tr\} \{tclk-tr\} \{2*tclk\})" savecurrent=false}
C {vsource.sym} -310 70 0 0 {name=V2 value="pulse(0 \{dvdd\} \{2*tclk\} \{tr\} \{tr\} \{2*tclk-tr\} \{4*tclk\})" savecurrent=false}
C {vsource.sym} -260 70 0 0 {name=V3 value="pulse(0 \{dvdd\} \{0.25*tclk\} \{tr\} \{tr\} \{0.5*tclk-tr\} \{tclk\})" savecurrent=false}
C {vsource.sym} -210 70 0 0 {name=V4 value=\{dvdd\} savecurrent=false}
C {vsource.sym} -150 70 0 0 {name=V5 value=\{dvss\} savecurrent=false}
C {gnd.sym} -260 140 0 0 {name=l1 lab=0}
C {lab_wire.sym} -360 0 0 0 {name=p1 sig_type=std_logic lab=C_in}
C {lab_wire.sym} -310 0 0 0 {name=p2 sig_type=std_logic lab=K_in}
C {lab_wire.sym} -260 0 0 0 {name=p3 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -210 0 0 0 {name=p4 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -150 0 0 0 {name=p5 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -20 -60 0 0 {name=p6 sig_type=std_logic lab=C_in}
C {lab_wire.sym} -20 -30 0 0 {name=p7 sig_type=std_logic lab=K_in}
C {lab_wire.sym} -20 0 0 0 {name=p8 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 60 -120 0 0 {name=p9 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 60 60 0 0 {name=p10 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 130 -60 0 1 {name=p11 sig_type=std_logic lab=C_out}
C {lab_wire.sym} 130 0 0 1 {name=p12 sig_type=std_logic lab=Q_out}
C {code.sym} -335 -200 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -1420 -1065 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.param dvdd=1.8 dvss=0 tclk=100n tr=100p tempv=27
.temp \{tempv\}
.csparam dvdd_c=\{dvdd\}
.csparam tclk_c=\{tclk\}
.csparam temp_c=\{tempv\}
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
.global VPWR VGND VPB VNB
Vpwr VPWR 0 \{dvdd\}
Vpb  VPB  0 \{dvdd\}
Vgnd VGND 0 \{dvss\}
Vnb  VNB  0 \{dvss\}
.control
  option gmin=1e-10 itl1=500 itl2=500
  save all
  let tsp = 12*tclk_c
  tran 10p $&tsp
  let vth = dvdd_c/2
  meas tran qmax max v(q_out) from=$&tclk_c to=$&tsp
  meas tran qmin min v(q_out) from=$&tclk_c to=$&tsp
  meas tran i1 avg i(V1) from=0 to=$&tsp
  meas tran i2 avg i(Vpwr) from=0 to=$&tsp
  echo DVDD = $&dvdd_c V, temperature = $&temp_c C, clock period = $&tclk_c s > acc_rows.txt
  echo Cycle K_in C_in Q_exp Q_sim Cout_exp Cout_sim Pass >> acc_rows.txt
  let qprev = 0
  let allok = 1
  let k = 0
  while k lt 12
    let kb = floor(k/2) - 2*floor(k/4)
    let cb = k - 2*floor(k/2)
    let tq = (k + 0.9)*tclk_c
    let tc = (k + 0.2)*tclk_c
    meas tran qv find v(q_out) at=$&tq
    meas tran cv find v(c_out) at=$&tc
    let qs = (qv gt vth)
    let cs = (cv gt vth)
    if k eq 0
      let qprev = qs
      let qe = qs
      let ce = cs
      let ok = 1
    else
      let sm = qprev + kb + cb
      let qe = sm - 2*floor(sm/2)
      let ce = floor(sm/2)
      let ok = (qs eq qe) * (cs eq ce)
      let qprev = qs
    end
    let allok = allok * ok
    echo $&k $&kb $&cb $&qe $&qs $&ce $&cs $&ok >> acc_rows.txt
    let k = k + 1
  end
  shell python3 /headless/.xschem/simulations/fmt_table.py acc_rows.txt acc_table.txt
  let qh = nint(qmax*1000)/1000
  let ql = nint(qmin*1000)/1000
  let pw = nint(-(i1 + i2)*dvdd_c*1e7)/10
  echo All cycles pass, 1 = yes: $&allok >> acc_table.txt
  echo Q max = $&qh V, Q min = $&ql V >> acc_table.txt
  echo Average power = $&pw uW >> acc_table.txt
  shell cat acc_table.txt
  write accumulator_bit_tb.raw v(clk) v(k_in) v(c_in) v(q_out) v(c_out) v(x1.net1)
.endc
"}
C {launcher.sym} 40 -480 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/accumulator_bit_tb.raw tran"
}
C {launcher.sym} 40 -420 0 0 {name=h6
descr="show results"
tclcommand="textwindow $netlist_dir/acc_table.txt"
}
