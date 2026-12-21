v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -220 -160 -220 -120 {lab=C_in0}
N -340 -160 -220 -160 {lab=C_in0}
N -340 -100 -280 -100 {lab=M[0]}
N -340 -20 -280 -20 {lab=DIV_ctrl[0]}
N -160 -60 -100 -60 {lab=SUM[0]}
N -220 -0 -220 40 {lab=C_in1}
N -220 40 -100 40 {lab=C_in1}
N 180 -160 180 -120 {lab=C_in1}
N 60 -160 180 -160 {lab=C_in1}
N 60 -100 120 -100 {lab=M[1]}
N 60 -20 120 -20 {lab=DIV_ctrl[1]}
N 240 -60 300 -60 {lab=SUM[1]}
N 180 0 180 40 {lab=C_in2}
N 180 40 300 40 {lab=C_in2}
N 540 -160 540 -120 {lab=C_in2}
N 420 -160 540 -160 {lab=C_in2}
N 420 -100 480 -100 {lab=M[2]}
N 420 -20 480 -20 {lab=B_3}
N 600 -60 660 -60 {lab=SUM[2]}
N 540 0 540 40 {lab=C_in3}
N 540 40 660 40 {lab=C_in3}
N -220 140 -220 180 {lab=C_in3}
N -340 140 -220 140 {lab=C_in3}
N -340 200 -280 200 {lab=M[3]}
N -340 280 -280 280 {lab=B_4}
N -160 240 -100 240 {lab=SUM[3]}
N -220 300 -220 340 {lab=C_in4}
N -220 340 -100 340 {lab=C_in4}
N 180 140 180 180 {lab=C_in4}
N 60 140 180 140 {lab=C_in4}
N 60 200 120 200 {lab=M[4]}
N 60 280 120 280 {lab=B_5}
N 240 240 300 240 {lab=SUM[4]}
N 180 300 180 340 {lab=#net1}
N 180 340 300 340 {lab=#net1}
N 40 -240 120 -240 {lab=SUM[0:4]}
N 200 -240 300 -240 {lab=B[0:4]}
C {xschem/full_adder.sym} -200 -60 0 0 {name=x1}
C {sky130_stdcells/inv_4.sym} 160 -240 0 0 {name=x6[0:4] VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {xschem/full_adder.sym} 200 -60 0 0 {name=x2}
C {xschem/full_adder.sym} 560 -60 0 0 {name=x3}
C {xschem/full_adder.sym} -200 240 0 0 {name=x4}
C {xschem/full_adder.sym} 200 240 0 0 {name=x5}
C {ipin.sym} -500 -140 0 0 {name=p1 lab=DIV_ctrl[0:1]}
C {ipin.sym} -500 -80 0 0 {name=p2 lab=M[0:4]}
C {opin.sym} -520 -30 0 0 {name=p3 lab=B[0:4]}
C {lab_wire.sym} -300 -100 0 0 {name=p4 sig_type=std_logic lab=M[0]}
C {lab_wire.sym} -300 -20 0 0 {name=p5 sig_type=std_logic lab=DIV_ctrl[0]}
C {lab_wire.sym} -300 -160 0 0 {name=p7 sig_type=std_logic lab=C_in0}
C {lab_wire.sym} -150 -60 0 1 {name=p8 sig_type=std_logic lab=SUM[0]}
C {lab_wire.sym} -150 40 0 1 {name=p9 sig_type=std_logic lab=C_in1}
C {lab_wire.sym} 80 -160 0 1 {name=p10 sig_type=std_logic lab=C_in1}
C {lab_wire.sym} 100 -100 0 0 {name=p11 sig_type=std_logic lab=M[1]}
C {lab_wire.sym} 110 -20 0 0 {name=p12 sig_type=std_logic lab=DIV_ctrl[1]}
C {lab_wire.sym} 250 -60 0 1 {name=p13 sig_type=std_logic lab=SUM[1]}
C {lab_wire.sym} 250 40 0 1 {name=p14 sig_type=std_logic lab=C_in2}
C {lab_wire.sym} 440 -160 0 1 {name=p15 sig_type=std_logic lab=C_in2}
C {lab_wire.sym} 590 40 0 1 {name=p16 sig_type=std_logic lab=C_in3}
C {lab_wire.sym} 610 -60 0 1 {name=p17 sig_type=std_logic lab=SUM[2]}
C {lab_wire.sym} 460 -100 0 0 {name=p18 sig_type=std_logic lab=M[2]}
C {lab_wire.sym} 470 -20 0 0 {name=p19 sig_type=std_logic lab=B_3}
C {lab_wire.sym} -300 280 0 0 {name=p20 sig_type=std_logic lab=B_4}
C {lab_wire.sym} -300 200 0 0 {name=p21 sig_type=std_logic lab=M[3]}
C {lab_wire.sym} -300 140 0 1 {name=p22 sig_type=std_logic lab=C_in3}
C {lab_wire.sym} -170 340 0 1 {name=p23 sig_type=std_logic lab=C_in4}
C {lab_wire.sym} -150 240 0 1 {name=p24 sig_type=std_logic lab=SUM[3]}
C {lab_wire.sym} 250 240 0 1 {name=p25 sig_type=std_logic lab=SUM[4]}
C {lab_wire.sym} 90 140 0 1 {name=p26 sig_type=std_logic lab=C_in4}
C {lab_wire.sym} 100 280 0 0 {name=p27 sig_type=std_logic lab=B_5}
C {lab_wire.sym} 100 200 0 0 {name=p28 sig_type=std_logic lab=M[4]}
C {noconn.sym} 300 340 2 0 {name=l1}
C {lab_wire.sym} 100 -240 0 0 {name=p30 sig_type=std_logic lab=SUM[0:4]}
C {lab_wire.sym} 230 -240 0 1 {name=p31 sig_type=std_logic lab=B[0:4]}
C {ipin.sym} -500 -200 0 0 {name=p6 lab=B_5}
C {ipin.sym} -500 -240 0 0 {name=p29 lab=B_4}
C {ipin.sym} -500 -280 0 0 {name=p32 lab=B_3}
C {ipin.sym} -500 -320 0 0 {name=p33 lab=C_in0}
