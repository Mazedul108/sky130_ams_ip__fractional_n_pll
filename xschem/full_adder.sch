v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -200 -120 20 -120 {lab=#net1}
N -380 -140 -320 -140 {lab=A}
N -380 -100 -320 -100 {lab=B}
N 140 -100 220 -100 {lab=SUM}
N -40 -80 20 -80 {lab=C_in}
N -40 -80 -40 60 {lab=C_in}
N -40 60 20 60 {lab=C_in}
N -80 100 20 100 {lab=#net1}
N -80 -120 -80 100 {lab=#net1}
N 140 80 260 80 {lab=#net2}
N -200 180 200 180 {lab=#net3}
N 200 120 200 180 {lab=#net3}
N 200 120 260 120 {lab=#net3}
N 380 100 480 100 {lab=C_out}
N -380 160 -320 160 {lab=A}
N -380 200 -320 200 {lab=B}
C {ipin.sym} -560 -180 0 0 {name=p1 lab=A}
C {ipin.sym} -560 -150 0 0 {name=p2 lab=B}
C {ipin.sym} -560 -120 0 0 {name=p3 lab=C_in}
C {opin.sym} -580 -80 0 0 {name=p4 lab=SUM}
C {opin.sym} -580 -50 0 0 {name=p5 lab=C_out}
C {lab_wire.sym} -350 -140 0 0 {name=p6 sig_type=std_logic lab=A}
C {lab_wire.sym} -350 -100 0 0 {name=p7 sig_type=std_logic lab=B}
C {lab_wire.sym} -350 160 0 0 {name=p8 sig_type=std_logic lab=A}
C {lab_wire.sym} -350 200 0 0 {name=p9 sig_type=std_logic lab=B}
C {lab_wire.sym} -40 0 0 0 {name=p10 sig_type=std_logic lab=C_in}
C {lab_wire.sym} 190 -100 0 0 {name=p11 sig_type=std_logic lab=SUM}
C {lab_wire.sym} 450 100 0 0 {name=p12 sig_type=std_logic lab=C_out}
C {sky130_stdcells/xor2_2.sym} -260 -120 0 0 {name=x1 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/xor2_2.sym} 80 -100 0 0 {name=x2 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_2.sym} 80 80 0 0 {name=x3 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_2.sym} 320 100 0 0 {name=x4 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/nand2_2.sym} -260 180 0 0 {name=x5 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
