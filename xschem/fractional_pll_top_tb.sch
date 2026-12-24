v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 1060 -1190 1860 -790 {flags=graph
y1=0.44
y2=2.7
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=2e-05
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=out
color=4
dataset=-1
unitx=1
logx=0
logy=0
sim_type=tran}
B 2 1060 -760 1860 -360 {flags=graph
y1=-0.17
y2=2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.23988e-05
x2=1.9907065e-05
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=dvout
color=7
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 1060 -340 1860 60 {flags=graph
y1=1.0049854
y2=1.0207684
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.23988e-05
x2=1.9907065e-05
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=v_control
color=10
dataset=-1
unitx=1
logx=0
logy=0
hcursor1_y=1.0094269
hcursor2_y=1.0167903}
B 2 1870 -340 2670 60 {flags=graph
y1=-0.2
y2=3.6
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.23988e-05
x2=1.9907065e-05
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
hcursor1_y=1.2472807
color=7
node=x1.up_cp
hcursor2_y=0.91181599}
B 2 1870 -750 2670 -350 {flags=graph
y1=-0.071
y2=1.9
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.23988e-05
x2=1.9907065e-05
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
hcursor1_y=1.2472807
color=10
node=x1.up_pfd}
B 2 2700 -350 3500 50 {flags=graph
y1=-0.2
y2=3.5
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.23988e-05
x2=1.9907065e-05
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
hcursor1_y=1.2472807
color=7
node=x1.down_cp}
B 2 2700 -760 3500 -360 {flags=graph
y1=-0.071
y2=1.9
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.23988e-05
x2=1.9907065e-05
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
hcursor1_y=0.75981846
color=10
node=x1.down_pfd}
B 2 1065 70 1865 470 {flags=graph
y1=-0.11
y2=3.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=1.23988e-05
x2=1.9907065e-05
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
node="x1.up_cp
x1.down_cp"
}
N -700 -90 -600 -90 {lab=vin_ref}
N -440 -480 -440 -330 {lab=DVDD}
N -320 -480 -320 -330 {lab=AVDD}
N -0 -480 -0 -330 {lab=IDC}
N 80 -480 80 -330 {lab=iref}
N 440 -480 440 -330 {lab=AVSS}
N 520 -480 520 -330 {lab=DVSS}
N -400 350 -400 440 {lab=K_in[0]}
N -360 350 -360 440 {lab=K_in[1]}
N -320 350 -320 440 {lab=K_in[2]}
N -280 350 -280 440 {lab=K_in[3]}
N -240 350 -240 440 {lab=K_in[4]}
N -200 350 -200 440 {lab=K_in[5]}
N -160 350 -160 440 {lab=K_in[6]}
N -120 350 -120 440 {lab=K_in[7]}
N -80 350 -80 440 {lab=K_in[8]}
N -40 350 -40 440 {lab=K_in[9]}
N -0 350 0 440 {lab=K_in[10]}
N 40 350 40 440 {lab=K_in[11]}
N 160 350 160 440 {lab=MC}
N 340 350 340 440 {lab=M[0]}
N 380 350 380 440 {lab=M[1]}
N 420 350 420 440 {lab=M[2]}
N 460 350 460 440 {lab=M[3]}
N 500 350 500 440 {lab=M[4]}
N 680 -170 760 -170 {lab=v_control}
N 680 -50 760 -50 {lab=out}
N 680 70 760 70 {lab=dvout}
N 680 190 760 190 {lab=vin_osc}
N -2070 -110 -2070 -30 {lab=M[4]}
N -2070 30 -2070 100 {lab=0}
N -2010 30 -2010 100 {lab=0}
N -2070 100 -2010 100 {lab=0}
N -2010 -110 -2010 -30 {lab=M[3]}
N -1950 30 -1950 100 {lab=0}
N -2010 100 -1950 100 {lab=0}
N -1950 -110 -1950 -30 {lab=M[2]}
N -1890 -110 -1890 -30 {lab=M[1]}
N -1890 30 -1890 100 {lab=0}
N -1950 100 -1890 100 {lab=0}
N -1830 30 -1830 100 {lab=0}
N -1890 100 -1830 100 {lab=0}
N -1830 -110 -1830 -30 {lab=M[0]}
N -1750 -110 -1750 -30 {lab=MC}
N -1750 30 -1750 100 {lab=0}
N -1830 100 -1750 100 {lab=0}
N -1630 30 -1630 100 {lab=0}
N -1750 100 -1630 100 {lab=0}
N -1630 -110 -1630 -30 {lab=K_in[0]}
N -1570 -110 -1570 -30 {lab=K_in[1]}
N -1570 30 -1570 100 {lab=0}
N -1630 100 -1570 100 {lab=0}
N -1510 -110 -1510 -30 {lab=K_in[2]}
N -1510 30 -1510 100 {lab=0}
N -1570 100 -1510 100 {lab=0}
N -1450 -110 -1450 -30 {lab=K_in[3]}
N -1450 30 -1450 100 {lab=0}
N -1510 100 -1450 100 {lab=0}
N -1390 -110 -1390 -30 {lab=K_in[4]}
N -1390 30 -1390 100 {lab=0}
N -1450 100 -1390 100 {lab=0}
N -1310 -110 -1310 -30 {lab=K_in[5]}
N -1310 30 -1310 100 {lab=0}
N -1390 100 -1310 100 {lab=0}
N -1250 30 -1250 100 {lab=0}
N -1310 100 -1250 100 {lab=0}
N -1250 -110 -1250 -30 {lab=K_in[6]}
N -1190 -110 -1190 -30 {lab=K_in[7]}
N -1190 30 -1190 100 {lab=0}
N -1250 100 -1190 100 {lab=0}
N -1130 30 -1130 100 {lab=0}
N -1190 100 -1130 100 {lab=0}
N -1130 -110 -1130 -30 {lab=K_in[8]}
N -1070 -110 -1070 -30 {lab=K_in[9]}
N -1070 30 -1070 100 {lab=0}
N -1130 100 -1070 100 {lab=0}
N -1010 -110 -1010 -30 {lab=K_in[10]}
N -1010 30 -1010 100 {lab=0}
N -1070 100 -1010 100 {lab=0}
N -930 -110 -930 -30 {lab=K_in[11]}
N -930 30 -930 100 {lab=0}
N -1010 100 -930 100 {lab=0}
N -2350 -110 -2350 -30 {lab=DVDD}
N -2290 -110 -2290 -30 {lab=AVDD}
N -2230 -110 -2230 -30 {lab=AVSS}
N -2170 -110 -2170 -30 {lab=DVSS}
N -2170 30 -2170 100 {lab=0}
N -2170 100 -2070 100 {lab=0}
N -2230 30 -2230 100 {lab=0}
N -2230 100 -2170 100 {lab=0}
N -2290 30 -2290 100 {lab=0}
N -2290 100 -2230 100 {lab=0}
N -2350 30 -2350 100 {lab=0}
N -2350 100 -2290 100 {lab=0}
N 760 190 760 240 {lab=vin_osc}
N 760 70 800 70 {lab=dvout}
N 800 70 800 240 {lab=dvout}
N 760 -50 840 -50 {lab=out}
N 840 -50 840 240 {lab=out}
N 760 -170 880 -170 {lab=v_control}
N 880 -170 880 240 {lab=v_control}
N -2560 -110 -2560 -30 {lab=AVDD}
N -2500 -110 -2500 -30 {lab=AVDD}
N -2500 30 -2500 100 {lab=iref}
N -2560 30 -2560 100 {lab=IDC}
N -2400 -110 -2400 -30 {lab=vin_ref}
N -2400 30 -2400 100 {lab=0}
N -2400 100 -2350 100 {lab=0}
C {xschem/fractional_pll_top.sym} 40 10 0 0 {name=x1}
C {vsource.sym} -2070 0 0 0 {name=V1 value=\{m4\} savecurrent=false}
C {vsource.sym} -2010 0 0 0 {name=V2 value=\{m3\} savecurrent=false}
C {vsource.sym} -1950 0 0 0 {name=V3 value=\{m2\} savecurrent=false}
C {vsource.sym} -1890 0 0 0 {name=V4 value=\{m1\} savecurrent=false}
C {vsource.sym} -1830 0 0 0 {name=V5 value=\{m0\} savecurrent=false}
C {vsource.sym} -1750 0 0 0 {name=V6 value=\{mc\} savecurrent=false}
C {vsource.sym} -1630 0 0 0 {name=V7 value=\{k0\} savecurrent=false}
C {vsource.sym} -1570 0 0 0 {name=V8 value=\{k1\} savecurrent=false}
C {vsource.sym} -1510 0 0 0 {name=V9 value=\{k2\} savecurrent=false}
C {vsource.sym} -1450 0 0 0 {name=V10 value=\{k3\} savecurrent=false}
C {vsource.sym} -1390 0 0 0 {name=V11 value=\{k4\} savecurrent=false}
C {vsource.sym} -1310 0 0 0 {name=V12 value=\{k5\} savecurrent=false}
C {vsource.sym} -1250 0 0 0 {name=V13 value=\{k6\} savecurrent=false}
C {vsource.sym} -1190 0 0 0 {name=V14 value=\{k7\} savecurrent=false}
C {vsource.sym} -1130 0 0 0 {name=V15 value=\{k8\} savecurrent=false}
C {vsource.sym} -1070 0 0 0 {name=V16 value=\{k9\} savecurrent=false}
C {vsource.sym} -1010 0 0 0 {name=V17 value=\{k10\} savecurrent=false}
C {vsource.sym} -930 0 0 0 {name=V18 value=\{k11\} savecurrent=false}
C {vsource.sym} -2350 0 0 0 {name=V19 value=\{dvdd\} savecurrent=false}
C {vsource.sym} -2290 0 0 0 {name=V20 value=\{avdd\} savecurrent=false}
C {vsource.sym} -2230 0 0 0 {name=V21 value=\{avss\} savecurrent=false}
C {vsource.sym} -2170 0 0 0 {name=V22 value=\{dvss\} savecurrent=false}
C {gnd.sym} -1700 100 0 0 {name=l1 lab=0}
C {lab_wire.sym} -640 -90 0 0 {name=p1 sig_type=std_logic lab=vin_ref}
C {lab_wire.sym} -400 380 3 0 {name=p2 sig_type=std_logic lab=K_in[0]}
C {lab_wire.sym} -360 380 3 0 {name=p3 sig_type=std_logic lab=K_in[1]}
C {lab_wire.sym} -320 380 3 0 {name=p4 sig_type=std_logic lab=K_in[2]}
C {lab_wire.sym} -280 380 3 0 {name=p5 sig_type=std_logic lab=K_in[3]}
C {lab_wire.sym} -240 380 3 0 {name=p6 sig_type=std_logic lab=K_in[4]}
C {lab_wire.sym} -200 380 3 0 {name=p7 sig_type=std_logic lab=K_in[5]}
C {lab_wire.sym} -160 380 3 0 {name=p8 sig_type=std_logic lab=K_in[6]}
C {lab_wire.sym} -120 380 3 0 {name=p9 sig_type=std_logic lab=K_in[7]}
C {lab_wire.sym} -80 380 3 0 {name=p10 sig_type=std_logic lab=K_in[8]}
C {lab_wire.sym} -40 380 3 0 {name=p11 sig_type=std_logic lab=K_in[9]}
C {lab_wire.sym} 0 380 3 0 {name=p12 sig_type=std_logic lab=K_in[10]}
C {lab_wire.sym} 40 380 3 0 {name=p13 sig_type=std_logic lab=K_in[11]}
C {lab_wire.sym} 160 380 3 0 {name=p14 sig_type=std_logic lab=MC}
C {lab_wire.sym} 340 380 3 0 {name=p15 sig_type=std_logic lab=M[0]}
C {lab_wire.sym} 380 380 3 0 {name=p16 sig_type=std_logic lab=M[1]}
C {lab_wire.sym} 420 380 3 0 {name=p17 sig_type=std_logic lab=M[2]}
C {lab_wire.sym} 460 380 3 0 {name=p18 sig_type=std_logic lab=M[3]}
C {lab_wire.sym} 500 380 3 0 {name=p19 sig_type=std_logic lab=M[4]}
C {lab_wire.sym} -440 -380 3 1 {name=p20 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -320 -380 3 1 {name=p21 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 0 -380 3 1 {name=p22 sig_type=std_logic lab=IDC}
C {lab_wire.sym} 80 -380 3 1 {name=p23 sig_type=std_logic lab=iref}
C {lab_wire.sym} 440 -380 3 1 {name=p24 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} 520 -380 3 1 {name=p25 sig_type=std_logic lab=DVSS}
C {noconn.sym} 760 240 3 0 {name=l2}
C {noconn.sym} 800 240 3 0 {name=l3}
C {noconn.sym} 840 240 3 0 {name=l4}
C {noconn.sym} 880 240 3 0 {name=l5}
C {lab_wire.sym} 730 -170 0 1 {name=p26 sig_type=std_logic lab=v_control}
C {lab_wire.sym} 730 -50 0 1 {name=p27 sig_type=std_logic lab=out}
C {lab_wire.sym} 730 70 0 1 {name=p28 sig_type=std_logic lab=dvout}
C {lab_wire.sym} 710 190 0 1 {name=p29 sig_type=std_logic lab=vin_osc}
C {lab_wire.sym} -1630 -50 3 1 {name=p30 sig_type=std_logic lab=K_in[0]}
C {lab_wire.sym} -1570 -50 3 1 {name=p31 sig_type=std_logic lab=K_in[1]}
C {lab_wire.sym} -1510 -50 3 1 {name=p32 sig_type=std_logic lab=K_in[2]}
C {lab_wire.sym} -1450 -50 3 1 {name=p33 sig_type=std_logic lab=K_in[3]}
C {lab_wire.sym} -1390 -50 3 1 {name=p34 sig_type=std_logic lab=K_in[4]}
C {lab_wire.sym} -1310 -50 3 1 {name=p35 sig_type=std_logic lab=K_in[5]}
C {lab_wire.sym} -1250 -50 3 1 {name=p36 sig_type=std_logic lab=K_in[6]}
C {lab_wire.sym} -1190 -50 3 1 {name=p37 sig_type=std_logic lab=K_in[7]}
C {lab_wire.sym} -1130 -50 3 1 {name=p38 sig_type=std_logic lab=K_in[8]}
C {lab_wire.sym} -1070 -50 3 1 {name=p39 sig_type=std_logic lab=K_in[9]}
C {lab_wire.sym} -1010 -40 3 1 {name=p40 sig_type=std_logic lab=K_in[10]}
C {lab_wire.sym} -930 -40 3 1 {name=p41 sig_type=std_logic lab=K_in[11]}
C {lab_wire.sym} -1830 -60 3 1 {name=p42 sig_type=std_logic lab=M[0]}
C {lab_wire.sym} -1890 -60 3 1 {name=p43 sig_type=std_logic lab=M[1]}
C {lab_wire.sym} -1950 -60 3 1 {name=p44 sig_type=std_logic lab=M[2]}
C {lab_wire.sym} -2010 -60 3 1 {name=p45 sig_type=std_logic lab=M[3]}
C {lab_wire.sym} -2070 -60 3 1 {name=p46 sig_type=std_logic lab=M[4]}
C {lab_wire.sym} -1750 -70 3 1 {name=p47 sig_type=std_logic lab=MC}
C {lab_wire.sym} -2350 -60 3 1 {name=p48 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -2290 -60 3 1 {name=p49 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -2230 -60 3 1 {name=p50 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -2170 -60 3 1 {name=p51 sig_type=std_logic lab=DVSS}
C {isource.sym} -2500 0 0 0 {name=I0 value=\{iref\}}
C {isource.sym} -2560 0 0 0 {name=I1 value=\{idc\}}
C {lab_wire.sym} -2560 -60 3 1 {name=p52 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -2500 -60 3 1 {name=p53 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -2560 90 3 1 {name=p54 sig_type=std_logic lab=IDC}
C {lab_wire.sym} -2500 90 3 1 {name=p55 sig_type=std_logic lab=iref}
C {code.sym} -775 -480 0 0 {name=SS_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice ss
"
spice_ignore=false}
C {code_shown.sym} -2300 245 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.param dvdd=1.62 dvss=0 avdd=3 avss=0 iref=5u idc=20u
.param tref=100n tdel=5n tr=100p tstop=20u tempv=-40
.param nw=31 kw=0 mc=\{dvdd\}
.param nexp=\{33+nw-32*floor((nw+1)/32)\}
.param m0=\{dvdd*(nw-2*floor(nw/2))\}
.param m1=\{dvdd*(floor(nw/2)-2*floor(nw/4))\}
.param m2=\{dvdd*(floor(nw/4)-2*floor(nw/8))\}
.param m3=\{dvdd*(floor(nw/8)-2*floor(nw/16))\}
.param m4=\{dvdd*(floor(nw/16)-2*floor(nw/32))\}
.param k0=\{dvdd*(kw-2*floor(kw/2))\}
.param k1=\{dvdd*(floor(kw/2)-2*floor(kw/4))\}
.param k2=\{dvdd*(floor(kw/4)-2*floor(kw/8))\}
.param k3=\{dvdd*(floor(kw/8)-2*floor(kw/16))\}
.param k4=\{dvdd*(floor(kw/16)-2*floor(kw/32))\}
.param k5=\{dvdd*(floor(kw/32)-2*floor(kw/64))\}
.param k6=\{dvdd*(floor(kw/64)-2*floor(kw/128))\}
.param k7=\{dvdd*(floor(kw/128)-2*floor(kw/256))\}
.param k8=\{dvdd*(floor(kw/256)-2*floor(kw/512))\}
.param k9=\{dvdd*(floor(kw/512)-2*floor(kw/1024))\}
.param k10=\{dvdd*(floor(kw/1024)-2*floor(kw/2048))\}
.param k11=\{dvdd*(floor(kw/2048)-2*floor(kw/4096))\}
.temp \{tempv\}
.csparam tstop_c=\{tstop\}
.csparam dvdd_c=\{dvdd\}
.csparam avdd_c=\{avdd\}
.csparam nexp_c=\{nexp\}
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
.global VPWR VGND VPB VNB
Vpwr VPWR 0 \{dvdd\}
Vpb  VPB  0 \{dvdd\}
Vgnd VGND 0 \{dvss\}
Vnb  VNB  0 \{dvss\}
Vd0 x1.DIV_ctrl[0] 0 \{dvdd\}
Vd1 x1.DIV_ctrl[1] 0 0
Ed0 dctl0 0 x1.DIV_ctrl[0] 0 1
Ed1 dctl1 0 x1.DIV_ctrl[1] 0 1
.ic v(v_control)=0
.ic v(out)=0
.option klu
.control
  set num_threads=4
  option gmin=1e-15 itl1=500 itl2=500 reltol=2e-3
  set wr_singlescale
  set wr_vecnames
  save v(vin_ref) v(vin_osc) v(dvout) v(out) v(x1.up_pfd) v(x1.down_pfd) v(x1.up_cp) v(x1.down_cp) v(v_control) v(dctl0) v(dctl1)
  optran 0 0 0 100p 20n 0
  tran 1p $&tstop_c 0 20p
  write fractional_pll_top_tb.raw v(vin_ref) v(vin_osc) v(dvout) v(out) v(x1.up_pfd) v(x1.down_pfd) v(x1.up_cp) v(x1.down_cp) v(v_control) v(dctl0) v(dctl1)
  wrdata pll_wave.txt v(vin_ref) v(vin_osc) v(dvout) v(out) v(x1.up_pfd) v(x1.down_pfd) v(x1.up_cp) v(x1.down_cp) v(v_control) v(dctl0) v(dctl1)
  shell python3 /headless/.xschem/simulations/pll_post_ssc.py pll_wave.txt $&dvdd_c $&avdd_c $&nexp_c 0.01 15 20
  load pll_div.raw
  write pll_div_b.raw all
  shell cat pll_results.txt
.endc
"}
C {launcher.sym} 900 -890 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/fractional_pll_top_tb.raw tran"
}
C {vsource.sym} -2400 0 0 0 {name=V23 value="pulse(0 \{dvdd\} \{tdel\} \{tr\} \{tr\} \{0.499*tref\} \{tref\})" savecurrent=false}
C {lab_wire.sym} -2400 -60 3 1 {name=p56 sig_type=std_logic lab=vin_ref}
C {launcher.sym} 900 -800 0 0 {name=h6
descr="show results"
tclcommand="textwindow $netlist_dir/pll_results.txt"
}
