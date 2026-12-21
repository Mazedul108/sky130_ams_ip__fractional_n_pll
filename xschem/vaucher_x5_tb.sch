v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 280 -1050 1080 -650 {flags=graph
y1=-0.43083585
y2=2.3189236
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=8.8880772e-07
x2=1.266408e-06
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
node=clk_out}
B 2 280 -630 1080 -230 {flags=graph
y1=-0.14
y2=1.9
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=8.8880772e-07
x2=1.266408e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=clk_in
color=11
dataset=-1
unitx=1
logx=0
logy=0
}
N -30 -40 20 -40 {lab=B[0:4]}
N -30 -10 20 -10 {lab=CLK_in}
N -30 20 20 20 {lab=MC}
N 80 50 80 100 {lab=DVSS}
N 140 -10 190 -10 {lab=CLK_out}
N 80 -120 80 -70 {lab=DVDD}
N -920 140 -920 180 {lab=0}
N -920 180 -870 180 {lab=0}
N -870 140 -870 180 {lab=0}
N -820 140 -820 180 {lab=0}
N -870 180 -820 180 {lab=0}
N -820 180 -770 180 {lab=0}
N -770 140 -770 180 {lab=0}
N -770 180 -720 180 {lab=0}
N -720 140 -720 180 {lab=0}
N -620 140 -620 180 {lab=0}
N -720 180 -620 180 {lab=0}
N -570 140 -570 180 {lab=0}
N -620 180 -570 180 {lab=0}
N -520 140 -520 180 {lab=0}
N -570 180 -520 180 {lab=0}
N -460 140 -460 180 {lab=0}
N -520 180 -460 180 {lab=0}
N -920 20 -920 80 {lab=#net1}
N -870 20 -870 80 {lab=#net2}
N -820 20 -820 80 {lab=#net3}
N -770 20 -770 80 {lab=#net4}
N -720 20 -720 80 {lab=#net5}
N -620 20 -620 80 {lab=MC}
N -570 20 -570 80 {lab=DVDD}
N -520 20 -520 80 {lab=DVSS}
N -460 20 -460 80 {lab=#net6}
N -920 -110 -920 -60 {lab=B[0]}
N -870 -110 -870 -60 {lab=B[1]}
N -820 -110 -820 -60 {lab=B[2]}
N -770 -110 -770 -60 {lab=B[3]}
N -720 -110 -720 -60 {lab=B[4]}
N -460 -110 -460 -60 {lab=#net7}
N -380 -110 -350 -110 {lab=#net8}
N -270 -110 -250 -110 {lab=#net9}
N -170 -110 -120 -110 {lab=CLK_in}
N -690 180 -690 220 {lab=0}
N 190 -10 190 30 {lab=CLK_out}
N 190 90 190 130 {lab=0}
C {xschem/vaucher_x5.sym} 80 -10 0 0 {name=x1}
C {vsource.sym} -920 110 0 0 {name=V1 value=\{b0\} savecurrent=false}
C {vsource.sym} -870 110 0 0 {name=V2 value=\{b1\} savecurrent=false}
C {vsource.sym} -820 110 0 0 {name=V3 value=\{b2\} savecurrent=false}
C {vsource.sym} -770 110 0 0 {name=V4 value=\{b3\} savecurrent=false}
C {vsource.sym} -720 110 0 0 {name=V5 value=\{b4\} savecurrent=false}
C {vsource.sym} -620 110 0 0 {name=V6 value=\{mc\} savecurrent=false}
C {vsource.sym} -570 110 0 0 {name=V7 value=\{dvdd\} savecurrent=false}
C {vsource.sym} -520 110 0 0 {name=V8 value=\{dvss\} savecurrent=false}
C {vsource.sym} -460 110 0 0 {name=V9 value="dc 0 ac 1 pulse(0 \{dvdd\} 0 \{tr\} \{tr\} \{tclk/2\} \{tclk\})" savecurrent=false}
C {sky130_stdcells/inv_16.sym} -920 -20 3 0 {name=x2 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_16.sym} -870 -20 3 0 {name=x3 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_16.sym} -820 -20 3 0 {name=x4 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_16.sym} -770 -20 3 0 {name=x5 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_16.sym} -720 -20 3 0 {name=x6 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_16.sym} -460 -20 3 0 {name=x7 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {lab_wire.sym} -920 -90 0 0 {name=p1 sig_type=std_logic lab=B[0]}
C {lab_wire.sym} -870 -90 0 0 {name=p2 sig_type=std_logic lab=B[1]}
C {lab_wire.sym} -820 -90 0 0 {name=p3 sig_type=std_logic lab=B[2]}
C {lab_wire.sym} -770 -90 0 0 {name=p4 sig_type=std_logic lab=B[3]}
C {lab_wire.sym} -720 -90 0 0 {name=p5 sig_type=std_logic lab=B[4]}
C {lab_wire.sym} -620 40 0 0 {name=p6 sig_type=std_logic lab=MC}
C {lab_wire.sym} 0 -40 0 0 {name=p7 sig_type=std_logic lab=B[0:4]}
C {lab_wire.sym} -570 40 0 0 {name=p8 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -520 40 0 0 {name=p9 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 0 20 0 0 {name=p10 sig_type=std_logic lab=MC}
C {lab_wire.sym} 80 -100 0 0 {name=p11 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 80 90 0 0 {name=p12 sig_type=std_logic lab=DVSS}
C {sky130_stdcells/inv_16.sym} -420 -110 0 0 {name=x8 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_16.sym} -310 -110 0 0 {name=x9 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_16.sym} -210 -110 0 0 {name=x10 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {lab_wire.sym} -140 -110 0 1 {name=p13 sig_type=std_logic lab=CLK_in}
C {lab_wire.sym} 0 -10 0 0 {name=p14 sig_type=std_logic lab=CLK_in}
C {gnd.sym} -690 220 0 0 {name=l1 lab=0}
C {lab_wire.sym} 160 -10 0 1 {name=p15 sig_type=std_logic lab=CLK_out}
C {code.sym} -235 -340 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -2330 -1325 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false
value="
.param dvdd=1.8 dvss=0 tclk=10n tr=50p tempv=27 mcen=1 pstart=0 pstop=0
.param b0=\{dvdd*(floor(pstart/1)-2*floor(pstart/2))\}
.param b1=\{dvdd*(floor(pstart/2)-2*floor(pstart/4))\}
.param b2=\{dvdd*(floor(pstart/4)-2*floor(pstart/8))\}
.param b3=\{dvdd*(floor(pstart/8)-2*floor(pstart/16))\}
.param b4=\{dvdd*(floor(pstart/16)-2*floor(pstart/32))\}
.param mc=\{dvdd*mcen\}
.temp \{tempv\}
.csparam dvdd_c=\{dvdd\}
.csparam tclk_c=\{tclk\}
.csparam temp_c=\{tempv\}
.csparam mcen_c=\{mcen\}
.csparam pstart_c=\{pstart\}
.csparam pstop_c=\{pstop\}
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
.global VPWR VGND VPB VNB
Vpwr VPWR 0 \{dvdd\}
Vpb  VPB  0 \{dvdd\}
Vgnd VGND 0 \{dvss\}
Vnb  VNB  0 \{dvss\}
.option klu
.control
  option gmin=1e-10 itl1=500 itl2=500 reltol=5e-3
  save v(clk_in) v(clk_out)
  let tmx = tclk_c/50
  let vth = dvdd_c/2
  echo DVDD = $&dvdd_c V, temperature = $&temp_c C, input clock period = $&tclk_c s, MC enable = $&mcen_c > vaucher_rows.txt
  echo P N_exp N_meas N_raw Fin_MHz Fout_MHz DutyIn_pct DutyOut_pct Pass >> vaucher_rows.txt
  let allok = 1
  let p = pstart_c
  while p le pstop_c
    let v0 = dvdd_c*(floor(p/1)-2*floor(p/2))
    let v1 = dvdd_c*(floor(p/2)-2*floor(p/4))
    let v2 = dvdd_c*(floor(p/4)-2*floor(p/8))
    let v3 = dvdd_c*(floor(p/8)-2*floor(p/16))
    let v4 = dvdd_c*(floor(p/16)-2*floor(p/32))
    alter v1 dc = $&v0
    alter v2 dc = $&v1
    alter v3 dc = $&v2
    alter v4 dc = $&v3
    alter v5 dc = $&v4
    let nexp = 32 + mcen_c*p
    let tsp = 16*nexp*tclk_c
    let tt = tsp/2
    let fi = 0
    let fo = 0
    let di = 0
    let dout = 0
    let nraw = 0
    let nmeas = 0
    reset
    tran 20p $&tsp 0 $&tmx
    meas tran imax max v(clk_in) from=$&tt to=$&tsp
    meas tran omax max v(clk_out) from=$&tt to=$&tsp
    meas tran omin min v(clk_out) from=$&tt to=$&tsp
    let sw = (omax gt vth) * (omin lt vth)
    if sw eq 1
      meas tran ti1 when v(clk_in)=$&vth rise=3
      meas tran ti2 when v(clk_in)=$&vth rise=13
      meas tran to1 when v(clk_out)=$&vth rise=4
      meas tran to2 when v(clk_out)=$&vth rise=9
      meas tran vai avg v(clk_in) from=$&ti1 to=$&ti2
      meas tran vao avg v(clk_out) from=$&to1 to=$&to2
      let fi = 10/(ti2 - ti1)
      let fo = 5/(to2 - to1)
      let di = vai/dvdd_c
      let dout = (vao - omin)/(omax - omin)
      let nraw = fi/fo
      let nmeas = nint(nraw)
    else
      echo clk_out does not toggle across the threshold for P = $&p
    end
    let ok = (nmeas eq nexp)
    let allok = allok * ok
    let fim = nint(fi/1e4)/100
    let fom = nint(fo/1e3)/1000
    let dim = nint(di*1000)/10
    let dom = nint(dout*1000)/10
    let nrr = nint(nraw*100)/100
    echo $&p $&nexp $&nmeas $&nrr $&fim $&fom $&dim $&dom $&ok >> vaucher_rows.txt
    let p = p + 1
  end
  let pl = p - 1
  shell cp vaucher_rows.txt vaucher_table.txt
  echo Last code, P = $&pl >> vaucher_table.txt
  echo Input clock frequency = $&fim MHz >> vaucher_table.txt
  echo Output clock frequency = $&fom MHz >> vaucher_table.txt
  echo Divider ratio, measured = $&nmeas, expected = $&nexp >> vaucher_table.txt
  echo Input duty cycle = $&dim pct >> vaucher_table.txt
  echo Output duty cycle = $&dom pct >> vaucher_table.txt
  echo All codes pass, 1 = yes: $&allok >> vaucher_table.txt
  shell cat vaucher_table.txt
  write vaucher_x5_tb.raw v(clk_in) v(clk_out)
.endc
"}
C {launcher.sym} 70 -790 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/vaucher_x5_tb.raw tran"
}
C {launcher.sym} 70 -730 0 0 {name=h6
descr="show results"
tclcommand="textwindow $netlist_dir/vaucher_rows.txt"

}
C {capa.sym} 190 60 0 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 190 130 0 0 {name=l2 lab=0}
