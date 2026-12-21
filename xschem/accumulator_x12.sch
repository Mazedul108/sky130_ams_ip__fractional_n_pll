v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -420 -320 -420 -270 {lab=DVDD}
N -420 -320 320 -320 {lab=DVDD}
N 320 -320 320 -270 {lab=DVDD}
N 60 -320 60 -270 {lab=DVDD}
N -180 -320 -180 -270 {lab=DVDD}
N -420 -150 -420 -100 {lab=DVSS}
N -420 -100 320 -100 {lab=DVSS}
N 320 -150 320 -100 {lab=DVSS}
N 60 -150 60 -100 {lab=DVSS}
N -180 -150 -180 -100 {lab=DVSS}
N -420 -20 -420 40 {lab=DVDD}
N -420 -20 320 -20 {lab=DVDD}
N 320 -20 320 40 {lab=DVDD}
N 60 -20 60 40 {lab=DVDD}
N -180 -20 -180 40 {lab=DVDD}
N -420 160 -420 220 {lab=DVSS}
N -420 220 320 220 {lab=DVSS}
N 320 160 320 220 {lab=DVSS}
N 60 160 60 220 {lab=DVSS}
N -180 160 -180 220 {lab=DVSS}
N -420 280 -420 320 {lab=DVDD}
N -420 280 320 280 {lab=DVDD}
N 320 280 320 320 {lab=DVDD}
N 60 280 60 320 {lab=DVDD}
N -180 280 -180 320 {lab=DVDD}
N -420 440 -420 480 {lab=DVSS}
N -420 480 320 480 {lab=DVSS}
N 320 440 320 480 {lab=DVSS}
N 60 440 60 480 {lab=DVSS}
N -180 440 -180 480 {lab=DVSS}
N -520 -240 -480 -240 {lab=DVSS}
N -540 -210 -480 -210 {lab=K_in[0]}
N -540 -240 -520 -240 {lab=DVSS}
N -540 -180 -480 -180 {lab=CLK}
N -360 -240 -240 -240 {lab=#net1}
N -360 -180 -320 -180 {lab=Q_out[0]}
N -280 -210 -240 -210 {lab=K_in[1]}
N -280 -180 -240 -180 {lab=CLK}
N -120 -240 -0 -240 {lab=#net2}
N 120 -240 260 -240 {lab=#net3}
N 380 -240 460 -240 {lab=C_34}
N 380 -180 460 -180 {lab=Q_out[3]}
N -120 -180 -80 -180 {lab=Q_out[1]}
N -40 -180 -0 -180 {lab=CLK}
N -40 -210 -0 -210 {lab=K_in[2]}
N 200 -210 260 -210 {lab=K_in[3]}
N 200 -180 260 -180 {lab=CLK}
N 120 -180 170 -180 {lab=Q_out[2]}
N -540 70 -480 70 {lab=C_34}
N -540 100 -480 100 {lab=K_in[4]}
N -540 130 -480 130 {lab=CLK}
N -360 70 -240 70 {lab=#net4}
N -360 130 -310 130 {lab=Q_out[4]}
N -290 130 -240 130 {lab=CLK}
N -290 100 -240 100 {lab=K_in[5]}
N -120 70 -0 70 {lab=#net5}
N -50 100 -0 100 {lab=K_in[6]}
N -50 130 -0 130 {lab=CLK}
N -120 130 -80 130 {lab=Q_out[5]}
N 120 70 260 70 {lab=#net6}
N 200 100 260 100 {lab=K_in[7]}
N 200 130 260 130 {lab=CLK}
N 120 130 170 130 {lab=Q_out[6]}
N 380 70 460 70 {lab=C_78}
N 380 130 460 130 {lab=Q_out[7]}
N -540 350 -480 350 {lab=C_78}
N -540 380 -480 380 {lab=K_in[8]}
N -540 410 -480 410 {lab=CLK}
N -360 350 -240 350 {lab=#net7}
N -360 410 -310 410 {lab=Q_out[8]}
N -290 410 -240 410 {lab=CLK}
N -290 380 -240 380 {lab=K_in[9]}
N -120 350 -0 350 {lab=#net8}
N -60 380 -0 380 {lab=K_in[10]}
N -60 410 -0 410 {lab=CLK}
N -120 410 -80 410 {lab=Q_out[9]}
N 120 350 260 350 {lab=#net9}
N 190 380 260 380 {lab=K_in[11]}
N 190 410 260 410 {lab=CLK}
N 120 410 170 410 {lab=Q_out[10]}
N 380 350 460 350 {lab=C_out}
N 380 410 460 410 {lab=Q_out[11]}
C {xschem/accumulator_bit.sym} -420 -210 0 0 {name=x1}
C {xschem/accumulator_bit.sym} -180 -210 0 0 {name=x2}
C {xschem/accumulator_bit.sym} 60 -210 0 0 {name=x3}
C {xschem/accumulator_bit.sym} 320 -210 0 0 {name=x4}
C {xschem/accumulator_bit.sym} -420 100 0 0 {name=x5}
C {xschem/accumulator_bit.sym} -180 100 0 0 {name=x6}
C {xschem/accumulator_bit.sym} 60 100 0 0 {name=x7}
C {xschem/accumulator_bit.sym} 320 100 0 0 {name=x8}
C {xschem/accumulator_bit.sym} -420 380 0 0 {name=x9}
C {xschem/accumulator_bit.sym} -180 380 0 0 {name=x10}
C {xschem/accumulator_bit.sym} 60 380 0 0 {name=x11}
C {xschem/accumulator_bit.sym} 320 380 0 0 {name=x12}
C {ipin.sym} -740 -110 0 0 {name=p1 lab=CLK}
C {ipin.sym} -740 -70 0 0 {name=p2 lab=K_in[0:11]}
C {iopin.sym} -760 -210 0 0 {name=p3 lab=DVDD}
C {iopin.sym} -760 -160 0 0 {name=p4 lab=DVSS}
C {lab_wire.sym} -40 -320 0 0 {name=p5 sig_type=std_logic lab=DVDD}
C {opin.sym} -760 -20 0 0 {name=p6 lab=Q_out[0:11]}
C {opin.sym} -760 20 0 0 {name=p7 lab=C_out}
C {lab_wire.sym} -40 -100 0 0 {name=p8 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -510 -240 0 0 {name=p9 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -510 -210 0 0 {name=p10 sig_type=std_logic lab=K_in[0]}
C {lab_wire.sym} -510 -180 0 0 {name=p11 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -350 -180 0 1 {name=p12 sig_type=std_logic lab=Q_out[0]}
C {lab_wire.sym} -250 -180 0 0 {name=p13 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -10 -180 0 0 {name=p14 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 240 -180 0 0 {name=p15 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -250 -210 0 0 {name=p16 sig_type=std_logic lab=K_in[1]}
C {lab_wire.sym} -10 -210 0 0 {name=p17 sig_type=std_logic lab=K_in[2]}
C {lab_wire.sym} 240 -210 0 0 {name=p18 sig_type=std_logic lab=K_in[3]}
C {lab_wire.sym} -110 -180 0 1 {name=p19 sig_type=std_logic lab=Q_out[1]}
C {lab_wire.sym} 130 -180 0 1 {name=p20 sig_type=std_logic lab=Q_out[2]}
C {lab_wire.sym} 400 -180 0 1 {name=p21 sig_type=std_logic lab=Q_out[3]}
C {lab_wire.sym} 410 -240 0 1 {name=p22 sig_type=std_logic lab=C_34}
C {lab_wire.sym} -60 -20 0 0 {name=p23 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -50 220 0 0 {name=p24 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -50 480 0 0 {name=p25 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -50 280 0 0 {name=p26 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -500 70 0 0 {name=p27 sig_type=std_logic lab=C_34}
C {lab_wire.sym} -500 100 0 0 {name=p28 sig_type=std_logic lab=K_in[4]}
C {lab_wire.sym} -250 100 0 0 {name=p29 sig_type=std_logic lab=K_in[5]}
C {lab_wire.sym} -10 100 0 0 {name=p30 sig_type=std_logic lab=K_in[6]}
C {lab_wire.sym} 240 100 0 0 {name=p31 sig_type=std_logic lab=K_in[7]}
C {lab_wire.sym} -500 130 0 0 {name=p32 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -250 130 0 0 {name=p33 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -10 130 0 0 {name=p34 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 240 130 0 0 {name=p35 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -350 130 0 1 {name=p36 sig_type=std_logic lab=Q_out[4]}
C {lab_wire.sym} -110 130 0 1 {name=p37 sig_type=std_logic lab=Q_out[5]}
C {lab_wire.sym} 130 130 0 1 {name=p38 sig_type=std_logic lab=Q_out[6]}
C {lab_wire.sym} 390 130 0 1 {name=p39 sig_type=std_logic lab=Q_out[7]}
C {lab_wire.sym} 400 70 0 1 {name=p40 sig_type=std_logic lab=C_78}
C {lab_wire.sym} -500 350 0 0 {name=p41 sig_type=std_logic lab=C_78}
C {lab_wire.sym} -350 410 0 1 {name=p42 sig_type=std_logic lab=Q_out[8]}
C {lab_wire.sym} -110 410 0 1 {name=p43 sig_type=std_logic lab=Q_out[9]}
C {lab_wire.sym} 130 410 0 1 {name=p44 sig_type=std_logic lab=Q_out[10]}
C {lab_wire.sym} 400 410 0 1 {name=p45 sig_type=std_logic lab=Q_out[11]}
C {lab_wire.sym} -500 410 0 0 {name=p46 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -250 410 0 0 {name=p47 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -10 410 0 0 {name=p48 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 240 410 0 0 {name=p49 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -490 380 0 0 {name=p50 sig_type=std_logic lab=K_in[8]}
C {lab_wire.sym} -250 380 0 0 {name=p51 sig_type=std_logic lab=K_in[9]}
C {lab_wire.sym} -10 380 0 0 {name=p52 sig_type=std_logic lab=K_in[10]}
C {lab_wire.sym} 250 380 0 0 {name=p53 sig_type=std_logic lab=K_in[11]}
C {lab_wire.sym} 410 350 0 1 {name=p54 sig_type=std_logic lab=C_out}
