v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -120 -60 -50 -60 {lab=CLK_ref}
N -120 120 -50 120 {lab=CLK_feedback}
N -120 160 -50 160 {lab=DVDD}
N -120 -100 -50 -100 {lab=DVDD}
N -0 -170 -0 -140 {lab=DVDD}
N -120 -170 -0 -170 {lab=DVDD}
N -120 -170 -120 -100 {lab=DVDD}
N -0 200 -0 230 {lab=DVDD}
N -120 230 -0 230 {lab=DVDD}
N -120 160 -120 230 {lab=DVDD}
N 60 200 60 230 {lab=DVSS}
N 30 -20 30 80 {lab=#net1}
N 60 -170 60 -140 {lab=DVSS}
N 110 -80 180 -80 {lab=UP}
N 110 140 180 140 {lab=DOWN}
N 30 30 140 30 {lab=#net1}
N 180 -80 580 -80 {lab=UP}
N 580 -80 580 20 {lab=UP}
N 530 20 580 20 {lab=UP}
N 180 140 580 140 {lab=DOWN}
N 580 60 580 140 {lab=DOWN}
N 530 60 580 60 {lab=DOWN}
N 140 30 150 30 {lab=#net1}
N 250 -60 250 -20 {lab=DVDD}
N 250 90 250 130 {lab=DVSS}
N 350 40 410 40 {lab=#net2}
C {xschem/dff_tspc_reset.sym} 30 -80 0 0 {name=x1}
C {xschem/dff_tspc_reset.sym} 30 140 2 1 {name=x2}
C {sky130_stdcells/and2_2.sym} 470 40 0 1 {name=x4 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {ipin.sym} -120 -60 0 0 {name=p1 lab=CLK_ref}
C {ipin.sym} -120 120 0 0 {name=p2 lab=CLK_feedback}
C {iopin.sym} -320 -140 0 0 {name=p3 lab=DVSS}
C {opin.sym} -310 -110 0 0 {name=p4 lab=UP}
C {opin.sym} -310 -80 0 0 {name=p5 lab=DOWN}
C {lab_wire.sym} 60 -160 2 0 {name=p6 sig_type=std_logic lab=DVSS}
C {iopin.sym} -320 -180 0 0 {name=p8 lab=DVDD}
C {lab_wire.sym} -70 -170 1 0 {name=p9 sig_type=std_logic lab=DVDD}
C {xschem/pfd_inverter_chain.sym} 250 70 0 1 {name=x3}
C {lab_wire.sym} 580 -70 2 0 {name=p13 sig_type=std_logic lab=UP}
C {lab_wire.sym} 580 120 2 0 {name=p14 sig_type=std_logic lab=DOWN}
C {lab_wire.sym} -60 230 3 0 {name=p7 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 60 220 2 0 {name=p10 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 250 110 2 0 {name=p11 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 250 -50 2 0 {name=p12 sig_type=std_logic lab=DVDD}
