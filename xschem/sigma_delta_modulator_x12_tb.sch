v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 520 -830 1320 -430 {flags=graph
y1=0
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.4796547e-07
x2=2.404439e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=clk
color=1
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 520 -420 1320 -20 {flags=graph
y1=-0.00096103458
y2=0.0011623318
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.4796547e-07
x2=2.404439e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=divo1
color=7
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 520 0 1320 400 {flags=graph
y1=-0.00096103458
y2=0.0011623318
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.4796547e-07
x2=2.404439e-07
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
node=divo0
hilight_wave=0}
N 170 -60 170 -20 {lab=DVDD}
N 30 20 90 20 {lab=K_in[0:11]}
N 30 100 90 100 {lab=CLK}
N 170 140 170 190 {lab=DVSS}
N 250 60 330 60 {lab=DIV_ctrl[0:1]}
N -860 0 -860 80 {lab=K_in[0]}
N -860 140 -860 200 {lab=0}
N -800 140 -800 200 {lab=0}
N -800 0 -800 80 {lab=K_in[1]}
N -740 0 -740 80 {lab=K_in[2]}
N -740 140 -740 200 {lab=0}
N -680 140 -680 200 {lab=0}
N -680 0 -680 80 {lab=K_in[3]}
N -620 0 -620 80 {lab=K_in[4]}
N -620 140 -620 200 {lab=0}
N -560 140 -560 200 {lab=0}
N -620 200 -560 200 {lab=0}
N -560 0 -560 80 {lab=K_in[5]}
N -510 0 -510 80 {lab=K_in[6]}
N -450 0 -450 80 {lab=K_in[7]}
N -390 0 -390 80 {lab=K_in[8]}
N -390 140 -390 200 {lab=0}
N -560 200 -390 200 {lab=0}
N -510 140 -510 200 {lab=0}
N -450 140 -450 190 {lab=0}
N -450 190 -450 200 {lab=0}
N -330 140 -330 200 {lab=0}
N -390 200 -330 200 {lab=0}
N -330 0 -330 80 {lab=K_in[9]}
N -270 0 -270 80 {lab=K_in[10]}
N -270 140 -270 200 {lab=0}
N -330 200 -270 200 {lab=0}
N -210 140 -210 200 {lab=0}
N -270 200 -210 200 {lab=0}
N -210 0 -210 80 {lab=K_in[11]}
N -680 200 -620 200 {lab=0}
N -740 200 -680 200 {lab=0}
N -800 200 -740 200 {lab=0}
N -860 200 -800 200 {lab=0}
N -150 0 -150 80 {lab=CLK}
N -150 140 -150 200 {lab=0}
N -210 200 -150 200 {lab=0}
N -100 140 -100 200 {lab=0}
N -150 200 -100 200 {lab=0}
N -50 140 -50 200 {lab=0}
N -100 200 -50 200 {lab=0}
N -100 0 -100 80 {lab=DVDD}
N -50 0 -50 80 {lab=DVSS}
N 340 200 340 260 {lab=0}
N 340 260 440 260 {lab=0}
N 440 200 440 260 {lab=0}
N 340 80 340 140 {lab=DIV_ctrl[0]}
N 440 80 440 140 {lab=DIV_ctrl[1]}
C {xschem/sigma_delta_modulator_x12.sym} 170 60 0 0 {name=x1}
C {vsource.sym} -860 110 0 0 {name=V1 value=\{k0\} savecurrent=false}
C {vsource.sym} -800 110 0 0 {name=V2 value=\{k1\} savecurrent=false}
C {vsource.sym} -740 110 0 0 {name=V3 value=\{k2\} savecurrent=false}
C {vsource.sym} -680 110 0 0 {name=V4 value=\{k3\} savecurrent=false}
C {vsource.sym} -620 110 0 0 {name=V5 value=\{k4\} savecurrent=false}
C {vsource.sym} -560 110 0 0 {name=V6 value=\{k5\} savecurrent=false}
C {vsource.sym} -510 110 0 0 {name=V7 value=\{k6\} savecurrent=false}
C {vsource.sym} -450 110 0 0 {name=V8 value=\{k7\} savecurrent=false}
C {vsource.sym} -390 110 0 0 {name=V9 value=\{k8\} savecurrent=false}
C {vsource.sym} -330 110 0 0 {name=V10 value=\{k9\} savecurrent=false}
C {vsource.sym} -270 110 0 0 {name=V11 value=\{k10\} savecurrent=false}
C {vsource.sym} -210 110 0 0 {name=V12 value=\{k11\} savecurrent=false}
C {vsource.sym} -150 110 0 0 {name=V13 value="pulse(0 \{dvdd\} 0 \{tr\} \{tr\} \{tclk/2\} \{tclk\})" savecurrent=false}
C {vsource.sym} -100 110 0 0 {name=V14 value=\{dvdd\} savecurrent=false}
C {vsource.sym} -50 110 0 0 {name=V15 value=\{dvss\} savecurrent=false}
C {gnd.sym} -530 200 0 0 {name=l1 lab=0}
C {lab_wire.sym} 60 20 0 0 {name=p1 sig_type=std_logic lab=K_in[0:11]}
C {lab_wire.sym} 60 100 0 0 {name=p2 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -860 20 0 0 {name=p3 sig_type=std_logic lab=K_in[0]}
C {lab_wire.sym} 170 -50 0 0 {name=p5 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 170 180 0 0 {name=p6 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 290 60 0 1 {name=p7 sig_type=std_logic lab=DIV_ctrl[0:1]}
C {capa.sym} 340 170 0 0 {name=C1
m=1
value=20f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 440 170 0 0 {name=C2
m=1
value=20f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 390 260 0 0 {name=l2 lab=0}
C {lab_wire.sym} 340 100 0 1 {name=p8 sig_type=std_logic lab=DIV_ctrl[0]}
C {lab_wire.sym} 440 120 0 1 {name=p9 sig_type=std_logic lab=DIV_ctrl[1]}
C {lab_wire.sym} -800 20 0 0 {name=p4 sig_type=std_logic lab=K_in[1]}
C {lab_wire.sym} -740 20 0 0 {name=p10 sig_type=std_logic lab=K_in[2]}
C {lab_wire.sym} -680 20 0 0 {name=p11 sig_type=std_logic lab=K_in[3]}
C {lab_wire.sym} -620 20 0 0 {name=p12 sig_type=std_logic lab=K_in[4]}
C {lab_wire.sym} -560 20 0 0 {name=p13 sig_type=std_logic lab=K_in[5]}
C {lab_wire.sym} -510 20 0 0 {name=p14 sig_type=std_logic lab=K_in[6]}
C {lab_wire.sym} -450 20 0 0 {name=p15 sig_type=std_logic lab=K_in[7]}
C {lab_wire.sym} -390 20 0 0 {name=p16 sig_type=std_logic lab=K_in[8]}
C {lab_wire.sym} -330 20 0 0 {name=p17 sig_type=std_logic lab=K_in[9]}
C {lab_wire.sym} -270 20 0 0 {name=p18 sig_type=std_logic lab=K_in[10]}
C {lab_wire.sym} -210 20 0 0 {name=p19 sig_type=std_logic lab=K_in[11]}
C {lab_wire.sym} -150 20 0 0 {name=p20 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -100 20 0 0 {name=p21 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -50 20 0 0 {name=p22 sig_type=std_logic lab=DVSS}
C {code.sym} -145 -180 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -1670 -1185 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.param dvdd=1.8 dvss=0 tclk=50n tr=100p tempv=27 kval=2048 ncyc=40 tol=0.1
.param k0=\{dvdd*(floor(kval/1)-2*floor(kval/2))\}
.param k1=\{dvdd*(floor(kval/2)-2*floor(kval/4))\}
.param k2=\{dvdd*(floor(kval/4)-2*floor(kval/8))\}
.param k3=\{dvdd*(floor(kval/8)-2*floor(kval/16))\}
.param k4=\{dvdd*(floor(kval/16)-2*floor(kval/32))\}
.param k5=\{dvdd*(floor(kval/32)-2*floor(kval/64))\}
.param k6=\{dvdd*(floor(kval/64)-2*floor(kval/128))\}
.param k7=\{dvdd*(floor(kval/128)-2*floor(kval/256))\}
.param k8=\{dvdd*(floor(kval/256)-2*floor(kval/512))\}
.param k9=\{dvdd*(floor(kval/512)-2*floor(kval/1024))\}
.param k10=\{dvdd*(floor(kval/1024)-2*floor(kval/2048))\}
.param k11=\{dvdd*(floor(kval/2048)-2*floor(kval/4096))\}
.temp \{tempv\}
.csparam dvdd_c=\{dvdd\}
.csparam tclk_c=\{tclk\}
.csparam temp_c=\{tempv\}
.csparam kval_c=\{kval\}
.csparam ncyc_c=\{ncyc\}
.csparam tol_c=\{tol\}
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
.global VPWR VGND VPB VNB
Vpwr VPWR 0 \{dvdd\}
Vpb  VPB  0 \{dvdd\}
Vgnd VGND 0 \{dvss\}
Vnb  VNB  0 \{dvss\}
Rdo0 DIV_ctrl[0] divo0 1
Rdo1 DIV_ctrl[1] divo1 1
Rdg0 divo0 0 1G
Rdg1 divo1 0 1G
.control
  option gmin=1e-10 itl1=500 itl2=500
  save all
  let tsp = ncyc_c*tclk_c
  tran 100p $&tsp 0 500p
  let vth = dvdd_c/2
  echo DVDD = $&dvdd_c V, temperature = $&temp_c C, clock period = $&tclk_c s, K = $&kval_c > sdm_rows.txt
  echo Cycle DIV1 DIV0 Code >> sdm_rows.txt
  let sumc = 0
  let cnt = 0
  let k = 2
  while k lt ncyc_c
    let tq = (k + 0.9)*tclk_c
    meas tran d0 find v(divo0) at=$&tq
    meas tran d1 find v(divo1) at=$&tq
    let b0 = (d0 gt vth)
    let b1 = (d1 gt vth)
    let code = 2*b1 + b0
    let sumc = sumc + code
    let cnt = cnt + 1
    echo $&k $&b1 $&b0 $&code >> sdm_rows.txt
    let k = k + 1
  end
  let avgc = sumc/cnt
  let expc = 1 + kval_c/4096
  let err = abs(avgc - expc)
  let pass = (err lt tol_c)
  let ae = nint(avgc*1000)/1000
  let ee = nint(expc*1000)/1000
  echo Average code = $&ae, expected 1 + K/4096 = $&ee > sdm_table.txt
  echo Pass, 1 = yes: $&pass >> sdm_table.txt
  shell cat sdm_table.txt
  write sigma_delta_modulator_x12_tb.raw v(clk) v(divo0) v(divo1)
.endc
"}
C {launcher.sym} 320 -530 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/sigma_delta_modulator_x12_tb.raw tran"
}
C {launcher.sym} 320 -440 0 0 {name=h6
descr="show results"
tclcommand="textwindow $netlist_dir/sdm_rows.txt"

}
