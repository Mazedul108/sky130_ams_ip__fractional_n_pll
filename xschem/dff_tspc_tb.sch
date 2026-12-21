v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 540 -1150 1340 -750 {flags=graph
y1=-0.083
y2=2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=6e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=in
color=4
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 540 -720 1340 -320 {flags=graph
y1=0
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=6e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=clk
color=6
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 540 -300 1340 100 {flags=graph
y1=-0.083
y2=2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=6e-08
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
node=q}
N -0 -90 0 -60 {lab=DVDD}
N -110 -20 -60 -20 {lab=in}
N -110 20 -60 20 {lab=clk}
N -0 60 -0 100 {lab=DVSS}
N 60 20 120 20 {lab=Q_bar}
N 60 -20 120 -20 {lab=Q}
N -0 -110 0 -90 {lab=DVDD}
N -600 -40 -600 40 {lab=DVDD}
N -540 -40 -540 40 {lab=DVSS}
N -480 -40 -480 40 {lab=in}
N -420 -40 -420 40 {lab=clk}
N -600 100 -600 140 {lab=0}
N -600 140 -600 150 {lab=0}
N -600 150 -520 150 {lab=0}
N -520 150 -420 150 {lab=0}
N -420 100 -420 150 {lab=0}
N -540 100 -540 150 {lab=0}
N -480 100 -480 150 {lab=0}
C {xschem/dff_tspc.sym} 0 0 0 0 {name=x1}
C {vsource.sym} -600 70 0 0 {name=V1 value=\{dvdd\} savecurrent=false}
C {vsource.sym} -540 70 0 0 {name=V2 value=\{dvss\} savecurrent=false}
C {vsource.sym} -480 70 0 0 {name=V3 value="pulse(0 \{dvdd\} \{0.8*tclk\} \{tr\} \{tr\} \{tclk-tr\} \{2*tclk\})" savecurrent=false}
C {vsource.sym} -420 70 0 0 {name=V4 value="pulse(0 \{dvdd\} \{0.1*tclk\} \{tr\} \{tr\} \{0.5*tclk-tr\} \{tclk\})" savecurrent=false}
C {gnd.sym} -520 150 0 0 {name=l1 lab=0}
C {lab_wire.sym} -600 -20 0 0 {name=p1 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -540 -20 0 0 {name=p2 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -480 -20 0 0 {name=p3 sig_type=std_logic lab=in}
C {lab_wire.sym} -420 -20 0 0 {name=p4 sig_type=std_logic lab=clk}
C {lab_wire.sym} -90 20 0 0 {name=p5 sig_type=std_logic lab=clk}
C {lab_wire.sym} -90 -20 0 0 {name=p6 sig_type=std_logic lab=in}
C {lab_wire.sym} 0 80 0 0 {name=p7 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 0 -100 0 0 {name=p8 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 80 -20 0 1 {name=p9 sig_type=std_logic lab=Q}
C {lab_wire.sym} 80 20 0 1 {name=p10 sig_type=std_logic lab=Q_bar}
C {code.sym} -390 -210 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -1465 -1105 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.param dvdd=1.8 dvss=0 tclk=10n tr=100p tempv=27
.temp \{tempv\}
.csparam dvdd_c=\{dvdd\}
.csparam temp_c=\{tempv\}
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
.control
  option gmin=1e-10 itl1=500 itl2=500
  save all
  echo DVDD = $&dvdd_c V, temperature = $&temp_c C > dff_sweep.txt
  echo Freq_MHz Period_ns Tcq_LH_ps Tcq_HL_ps Rise_ps Fall_ps Qmax_V Qmin_V Power_uW Pass >> dff_sweep.txt
  foreach tcv 100e-9 3.125e-9 2.22222e-9 1.42857e-9 1.66667e-9
    let tc = $tcv
    let trv = tc/50
    if trv gt 100e-12
      let trv = 100e-12
    end
    let tsp = 6*tc
    alterparam tclk = $&tc
    alterparam tr = $&trv
    reset
    tran 10p $&tsp
    let vth = dvdd_c/2
    let v10 = 0.1*dvdd_c
    let v90 = 0.9*dvdd_c
    let td_r = 1.05*tc
    let td_f = 2.05*tc
    meas tran tcq_lh trig v(clk) val=$&vth rise=2 targ v(q) val=$&vth rise=1
    meas tran tcq_hl trig v(clk) val=$&vth rise=3 targ v(q) val=$&vth fall=1
    meas tran trise trig v(q) val=$&v10 rise=1 td=$&td_r targ v(q) val=$&v90 rise=1 td=$&td_r
    meas tran tfall trig v(q) val=$&v90 fall=1 td=$&td_f targ v(q) val=$&v10 fall=1 td=$&td_f
    meas tran qmax max v(q) from=$&tc to=$&tsp
    meas tran qmin min v(q) from=$&tc to=$&tsp
    meas tran iavg avg i(V1) from=0 to=$&tsp
    let ok = (qmax gt v90) * (qmin lt v10) * (tcq_lh gt 0) * (tcq_hl gt 0) * (tcq_lh lt 0.5*tc) * (tcq_hl lt 0.5*tc)
    let f_mhz = nint(1e-6/tc*10)/10
    let t_ns = nint(tc*1e11)/100
    let a = nint(tcq_lh*1e13)/10
    let b = nint(tcq_hl*1e13)/10
    let c = nint(trise*1e13)/10
    let d = nint(tfall*1e13)/10
    let p = nint(-iavg*dvdd_c*1e7)/10
    echo $&f_mhz $&t_ns $&a $&b $&c $&d $&qmax $&qmin $&p $&ok >> dff_sweep.txt
  end
  shell cat dff_sweep.txt
  write dff_tspc_tb.raw v(clk) v(in) v(q) v(q_bar) v(x1.a) v(x1.b)
.endc
"}
C {launcher.sym} 330 -340 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/dff_tspc_tb.raw tran"
}
C {launcher.sym} 230 -430 0 0 {name=h6
descr="show results"
tclcommand="textwindow $netlist_dir/dff_sweep.txt"
}
