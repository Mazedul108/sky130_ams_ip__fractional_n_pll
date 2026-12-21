v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -220 -160 -220 -120 {lab=AVDD}
N -220 -160 20 -160 {lab=AVDD}
N 20 -160 20 -120 {lab=AVDD}
N 260 -160 260 -120 {lab=AVDD}
N 20 -160 260 -160 {lab=AVDD}
N -340 -160 -220 -160 {lab=AVDD}
N -360 -80 -300 -80 {lab=vbp}
N -360 -0 -300 0 {lab=vbn}
N -380 -40 -300 -40 {lab=vout}
N -140 -40 -60 -40 {lab=#net1}
N 100 -40 180 -40 {lab=#net2}
N 340 -40 400 -40 {lab=vout}
N 400 -40 400 100 {lab=vout}
N -400 100 400 100 {lab=vout}
N -400 -40 -400 100 {lab=vout}
N -400 -40 -380 -40 {lab=vout}
N -220 40 -220 80 {lab=AVSS}
N -220 80 20 80 {lab=AVSS}
N 20 40 20 80 {lab=AVSS}
N 260 40 260 80 {lab=AVSS}
N 20 80 260 80 {lab=AVSS}
N -340 80 -220 80 {lab=AVSS}
N -360 180 -360 220 {lab=AVDD}
N -280 180 -280 220 {lab=iref}
N -240 260 -160 260 {lab=vbp}
N -240 340 -160 340 {lab=vbn}
N -320 380 -320 440 {lab=AVSS}
N -460 300 -400 300 {lab=vctrl}
N -120 -80 -60 -80 {lab=vbp}
N -120 -0 -60 -0 {lab=vbn}
N 120 -80 180 -80 {lab=vbp}
N 120 -0 180 -0 {lab=vbn}
C {xschem/current_starving_inv_analog.sym} -220 -40 0 0 {name=x1}
C {xschem/current_starving_inv_analog.sym} 20 -40 0 0 {name=x2}
C {xschem/current_starving_inv_analog.sym} 260 -40 0 0 {name=x3}
C {xschem/control_starved_vco_analog.sym} -320 300 0 0 {name=x4}
C {iopin.sym} -580 -70 0 0 {name=p1 lab=AVDD}
C {ipin.sym} -540 60 0 0 {name=p2 lab=vctrl}
C {opin.sym} -560 90 0 0 {name=p3 lab=vout}
C {iopin.sym} -580 -30 0 0 {name=p4 lab=AVSS}
C {ipin.sym} -540 30 0 0 {name=p5 lab=iref}
C {lab_wire.sym} -330 -160 0 0 {name=p6 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -320 80 0 0 {name=p7 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -340 -80 0 0 {name=p8 sig_type=std_logic lab=vbp}
C {lab_wire.sym} -340 0 0 0 {name=p9 sig_type=std_logic lab=vbn}
C {lab_wire.sym} -360 190 0 0 {name=p10 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -320 430 0 1 {name=p11 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -180 260 0 1 {name=p12 sig_type=std_logic lab=vbp}
C {lab_wire.sym} -180 340 0 1 {name=p13 sig_type=std_logic lab=vbn}
C {lab_wire.sym} -420 300 0 0 {name=p14 sig_type=std_logic lab=vctrl}
C {lab_wire.sym} -280 190 0 1 {name=p15 sig_type=std_logic lab=iref}
C {lab_wire.sym} 370 -40 0 1 {name=p16 sig_type=std_logic lab=vout}
C {lab_wire.sym} -90 -80 0 0 {name=p17 sig_type=std_logic lab=vbp}
C {lab_wire.sym} 150 -80 0 0 {name=p18 sig_type=std_logic lab=vbp}
C {lab_wire.sym} -90 0 0 0 {name=p19 sig_type=std_logic lab=vbn}
C {lab_wire.sym} 150 0 0 0 {name=p20 sig_type=std_logic lab=vbn}
C {lab_wire.sym} -90 -40 0 0 {name=p21 sig_type=std_logic lab=a}
C {lab_wire.sym} 140 -40 0 0 {name=p22 sig_type=std_logic lab=b}
