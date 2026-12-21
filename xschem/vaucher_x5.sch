v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -310 -90 -260 -90 {lab=MC_1}
N -310 -60 -260 -60 {lab=B[0]}
N -310 -30 -260 -30 {lab=CLK_in}
N -200 -0 -200 40 {lab=DVSS}
N -200 -160 -200 -120 {lab=DVDD}
N -140 -80 -80 -80 {lab=CLK_out_1}
N -140 -40 -80 -40 {lab=#net1}
N 20 -90 70 -90 {lab=MC_2}
N 20 -60 70 -60 {lab=B[1]}
N 20 -30 70 -30 {lab=CLK_out_1}
N 130 0 130 40 {lab=DVSS}
N 130 -160 130 -120 {lab=DVDD}
N 190 -80 250 -80 {lab=CLK_out_2}
N 190 -40 250 -40 {lab=MC_1}
N 340 -90 390 -90 {lab=MC_3}
N 340 -60 390 -60 {lab=B[2]}
N 340 -30 390 -30 {lab=CLK_out_2}
N 450 0 450 40 {lab=DVSS}
N 450 -160 450 -120 {lab=DVDD}
N 510 -80 570 -80 {lab=CLK_out_3}
N 510 -40 570 -40 {lab=MC_2}
N -310 190 -260 190 {lab=MC_4}
N -310 220 -260 220 {lab=B[3]}
N -310 250 -260 250 {lab=CLK_out_3}
N -200 280 -200 320 {lab=DVSS}
N -200 120 -200 160 {lab=DVDD}
N -140 200 -80 200 {lab=CLK_out_4}
N -140 240 -80 240 {lab=MC_3}
N 20 190 70 190 {lab=MC}
N 20 220 70 220 {lab=B[4]}
N 20 250 70 250 {lab=CLK_out_4}
N 130 280 130 320 {lab=DVSS}
N 130 120 130 160 {lab=DVDD}
N 190 200 250 200 {lab=CLK_out}
N 190 240 250 240 {lab=MC_4}
C {xschem/voucher_unit_cell_II.sym} -200 -60 0 0 {name=x1}
C {lab_wire.sym} -270 -30 0 0 {name=p1 sig_type=std_logic lab=CLK_in}
C {lab_wire.sym} -270 -60 0 0 {name=p2 sig_type=std_logic lab=B[0]}
C {lab_wire.sym} -270 -90 0 0 {name=p3 sig_type=std_logic lab=MC_1}
C {lab_wire.sym} -120 -80 0 1 {name=p4 sig_type=std_logic lab=CLK_out_1}
C {lab_wire.sym} -200 -140 0 0 {name=p5 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -200 30 0 0 {name=p6 sig_type=std_logic lab=DVSS}
C {xschem/voucher_unit_cell_II.sym} 130 -60 0 0 {name=x2}
C {lab_wire.sym} 60 -60 0 0 {name=p8 sig_type=std_logic lab=B[1]}
C {lab_wire.sym} 60 -90 0 0 {name=p9 sig_type=std_logic lab=MC_2}
C {lab_wire.sym} 210 -80 0 1 {name=p10 sig_type=std_logic lab=CLK_out_2}
C {lab_wire.sym} 130 -140 0 0 {name=p11 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 130 30 0 0 {name=p12 sig_type=std_logic lab=DVSS}
C {xschem/voucher_unit_cell_II.sym} 450 -60 0 0 {name=x3}
C {lab_wire.sym} 380 -60 0 0 {name=p14 sig_type=std_logic lab=B[2]}
C {lab_wire.sym} 370 -90 0 0 {name=p15 sig_type=std_logic lab=MC_3}
C {lab_wire.sym} 530 -80 0 1 {name=p16 sig_type=std_logic lab=CLK_out_3}
C {lab_wire.sym} 450 -140 0 0 {name=p17 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 450 30 0 0 {name=p18 sig_type=std_logic lab=DVSS}
C {xschem/voucher_unit_cell_II.sym} -200 220 0 0 {name=x4}
C {lab_wire.sym} -270 220 0 0 {name=p20 sig_type=std_logic lab=B[3]}
C {lab_wire.sym} -270 190 0 0 {name=p21 sig_type=std_logic lab=MC_4}
C {lab_wire.sym} -120 200 0 1 {name=p22 sig_type=std_logic lab=CLK_out_4}
C {lab_wire.sym} -200 140 0 0 {name=p23 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -200 310 0 0 {name=p24 sig_type=std_logic lab=DVSS}
C {xschem/voucher_unit_cell_II.sym} 130 220 0 0 {name=x5}
C {lab_wire.sym} 60 220 0 0 {name=p26 sig_type=std_logic lab=B[4]}
C {lab_wire.sym} 50 190 0 0 {name=p27 sig_type=std_logic lab=MC}
C {lab_wire.sym} 210 200 0 1 {name=p28 sig_type=std_logic lab=CLK_out}
C {lab_wire.sym} 130 140 0 0 {name=p29 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 130 310 0 0 {name=p30 sig_type=std_logic lab=DVSS}
C {noconn.sym} -80 -40 3 0 {name=l1}
C {lab_wire.sym} 60 -30 0 0 {name=p7 sig_type=std_logic lab=CLK_out_1}
C {lab_wire.sym} 380 -30 0 0 {name=p13 sig_type=std_logic lab=CLK_out_2}
C {lab_wire.sym} 530 -40 0 1 {name=p31 sig_type=std_logic lab=MC_2}
C {lab_wire.sym} 210 -40 0 1 {name=p32 sig_type=std_logic lab=MC_1}
C {lab_wire.sym} -270 250 0 0 {name=p19 sig_type=std_logic lab=CLK_out_3}
C {lab_wire.sym} -120 240 0 1 {name=p33 sig_type=std_logic lab=MC_3}
C {lab_wire.sym} 60 250 0 0 {name=p25 sig_type=std_logic lab=CLK_out_4}
C {lab_wire.sym} 210 240 0 1 {name=p34 sig_type=std_logic lab=MC_4}
C {iopin.sym} -480 -200 0 0 {name=p35 lab=DVDD}
C {iopin.sym} -480 -160 0 0 {name=p36 lab=DVSS}
C {ipin.sym} -460 -120 0 0 {name=p37 lab=CLK_in}
C {ipin.sym} -460 -80 0 0 {name=p38 lab=MC}
C {ipin.sym} -460 -50 0 0 {name=p39 lab=B[0:4]}
C {opin.sym} -480 0 0 0 {name=p40 lab=CLK_out}
