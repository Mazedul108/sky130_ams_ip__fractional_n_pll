v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -60 -20 10 -20 {lab=#net1}
N -120 40 -120 60 {lab=C_out}
N -120 60 -80 60 {lab=C_out}
N -120 -110 -120 -80 {lab=C_in}
N -170 -110 -120 -110 {lab=C_in}
N -220 -60 -180 -60 {lab=Q_out}
N -220 -140 -220 -60 {lab=Q_out}
N -220 -140 160 -140 {lab=Q_out}
N 160 -140 160 -20 {lab=Q_out}
N 130 -20 160 -20 {lab=Q_out}
N 130 20 200 20 {lab=Q_bar}
N -40 20 10 20 {lab=CLK}
N -220 20 -180 20 {lab=#net2}
N 70 -100 70 -60 {lab=DVDD}
N 70 60 70 100 {lab=DVSS}
C {xschem/dff_tspc.sym} 70 0 0 0 {name=x1}
C {xschem/full_adder.sym} -100 -20 0 0 {name=x2}
C {iopin.sym} -410 -160 0 0 {name=p1 lab=DVDD}
C {ipin.sym} -360 -100 0 0 {name=p2 lab=K_in}
C {iopin.sym} -410 -130 0 0 {name=p14 lab=DVSS}
C {ipin.sym} -360 -70 0 0 {name=p15 lab=CLK}
C {opin.sym} -380 0 0 0 {name=p16 lab=Q_out}
C {ipin.sym} -360 -40 0 0 {name=p3 lab=C_in}
C {lab_wire.sym} 160 -30 0 1 {name=p12 sig_type=std_logic lab=Q_out}
C {lab_wire.sym} 160 20 0 1 {name=p4 sig_type=std_logic lab=Q_bar}
C {lab_wire.sym} 70 -90 0 1 {name=p5 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 70 90 0 1 {name=p6 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -10 20 0 0 {name=p7 sig_type=std_logic lab=CLK}
C {opin.sym} -380 40 0 0 {name=p8 lab=C_out}
C {lab_wire.sym} -100 60 0 1 {name=p9 sig_type=std_logic lab=C_out}
C {lab_wire.sym} -160 -110 0 1 {name=p10 sig_type=std_logic lab=C_in}
C {lab_wire.sym} -200 20 0 0 {name=p11 sig_type=std_logic lab=K_in}
