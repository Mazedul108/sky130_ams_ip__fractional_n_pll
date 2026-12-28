v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -300 -20 -220 -20 {lab=K_in[0:11]}
N -300 20 -220 20 {lab=CLK}
N -160 -120 -160 -60 {lab=DVDD}
N -160 60 -160 120 {lab=DVSS}
N -100 -20 40 -20 {lab=Q_int[0:11]}
N -30 20 40 20 {lab=CLK}
N 160 20 300 20 {lab=#net1}
N 160 -20 240 -20 {lab=Q_out[0:11]}
N 360 -80 360 -20 {lab=DVDD}
N 100 -120 100 -60 {lab=DVDD}
N 100 60 100 120 {lab=DVSS}
N 360 100 360 140 {lab=DVSS}
N 420 20 500 20 {lab=#net2}
N 420 60 480 60 {lab=#net3}
N 240 60 300 60 {lab=CLK}
N 180 200 300 200 {lab=#net1}
N 180 20 180 200 {lab=#net1}
N -100 20 -60 20 {lab=#net4}
N -60 20 -60 280 {lab=#net4}
N 580 20 620 20 {lab=#net5}
N 360 300 360 320 {lab=DIV_ctrl[1]}
N 620 20 620 160 {lab=#net5}
N 360 160 620 160 {lab=#net5}
N 360 160 360 180 {lab=#net5}
N 360 320 480 320 {lab=DIV_ctrl[1]}
N 420 240 480 240 {lab=DIV_ctrl[0]}
N -440 220 -440 270 {lab=Q_out[4]}
N -400 220 -400 270 {lab=Q_out[5]}
N -360 220 -360 270 {lab=Q_out[6]}
N -320 220 -320 270 {lab=Q_out[7]}
N -280 220 -280 270 {lab=Q_out[8]}
N -240 220 -240 270 {lab=Q_out[9]}
N -200 220 -200 270 {lab=Q_out[10]}
N -160 220 -160 270 {lab=Q_out[11]}
N -600 220 -600 270 {lab=Q_out[0]}
N -560 220 -560 270 {lab=Q_out[1]}
N -520 220 -520 270 {lab=Q_out[2]}
N -480 220 -480 270 {lab=Q_out[3]}
N -60 280 40 280 {lab=#net4}
N 160 280 300 280 {lab=#net6}
N 100 180 100 240 {lab=DVDD}
N 100 360 100 410 {lab=DVSS}
N 160 320 220 320 {lab=#net7}
N -40 320 40 320 {lab=CLK}
C {xschem/accumulator_x12.sym} -160 0 0 0 {name=x1}
C {xschem/accumulator_x12.sym} 100 0 0 0 {name=x2}
C {xschem/dff_tspc.sym} 360 40 0 0 {name=x3}
C {xschem/full_adder.sym} 380 240 0 0 {name=x4}
C {sky130_stdcells/inv_4.sym} 540 20 0 0 {name=x5 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {iopin.sym} -430 -80 0 0 {name=p1 lab=DVDD}
C {iopin.sym} -430 -40 0 0 {name=p2 lab=DVSS}
C {ipin.sym} -410 0 0 0 {name=p3 lab=K_in[0:11]}
C {ipin.sym} -410 40 0 0 {name=p4 lab=CLK}
C {opin.sym} -430 90 0 0 {name=p5 lab=DIV_ctrl[0:1]}
C {lab_wire.sym} 440 240 0 1 {name=p6 sig_type=std_logic lab=DIV_ctrl[0]}
C {lab_wire.sym} 440 320 0 1 {name=p7 sig_type=std_logic lab=DIV_ctrl[1]}
C {lab_wire.sym} 360 -60 0 1 {name=p8 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 360 130 0 1 {name=p9 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 100 -100 0 1 {name=p10 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -160 -100 0 1 {name=p11 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 100 100 0 1 {name=p12 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -160 100 0 1 {name=p13 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -240 -20 0 0 {name=p14 sig_type=std_logic lab=K_in[0:11]}
C {lab_wire.sym} -240 20 0 0 {name=p15 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -80 -20 0 1 {name=p16 sig_type=std_logic lab=Q_int[0:11]}
C {lab_wire.sym} 180 -20 0 1 {name=p17 sig_type=std_logic lab=Q_out[0:11]}
C {lab_wire.sym} 10 20 0 0 {name=p18 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 280 60 0 0 {name=p19 sig_type=std_logic lab=CLK}
C {noconn.sym} -440 270 3 0 {name=l1}
C {noconn.sym} -400 270 3 0 {name=l2}
C {noconn.sym} -360 270 3 0 {name=l3}
C {noconn.sym} -320 270 3 0 {name=l4}
C {noconn.sym} -280 270 3 0 {name=l5}
C {noconn.sym} -240 270 3 0 {name=l6}
C {noconn.sym} -200 270 3 0 {name=l7}
C {noconn.sym} -160 270 3 0 {name=l8}
C {noconn.sym} -600 270 3 0 {name=l9}
C {noconn.sym} -560 270 3 0 {name=l10}
C {noconn.sym} -520 270 3 0 {name=l11}
C {noconn.sym} -480 270 3 0 {name=l12}
C {lab_wire.sym} -600 260 3 1 {name=p21 sig_type=std_logic lab=Q_out[0]}
C {lab_wire.sym} -560 260 3 1 {name=p22 sig_type=std_logic lab=Q_out[1]}
C {lab_wire.sym} -520 260 3 1 {name=p23 sig_type=std_logic lab=Q_out[2]}
C {lab_wire.sym} -480 260 3 1 {name=p24 sig_type=std_logic lab=Q_out[3]}
C {lab_wire.sym} -440 260 3 1 {name=p25 sig_type=std_logic lab=Q_out[4]}
C {lab_wire.sym} -400 260 3 1 {name=p26 sig_type=std_logic lab=Q_out[5]}
C {lab_wire.sym} -360 260 3 1 {name=p27 sig_type=std_logic lab=Q_out[6]}
C {lab_wire.sym} -320 260 3 1 {name=p28 sig_type=std_logic lab=Q_out[7]}
C {lab_wire.sym} -280 260 3 1 {name=p29 sig_type=std_logic lab=Q_out[8]}
C {lab_wire.sym} -240 260 3 1 {name=p30 sig_type=std_logic lab=Q_out[9]}
C {lab_wire.sym} -200 260 3 1 {name=p31 sig_type=std_logic lab=Q_out[10]}
C {lab_wire.sym} -160 260 3 1 {name=p32 sig_type=std_logic lab=Q_out[11]}
C {xschem/dff_tspc.sym} 100 300 0 0 {name=x6}
C {lab_wire.sym} 0 320 0 0 {name=p33 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 100 230 0 1 {name=p35 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 100 390 0 1 {name=p36 sig_type=std_logic lab=DVSS}
C {noconn.sym} 220 320 3 0 {name=l13}
C {noconn.sym} 480 60 3 0 {name=l14}
