v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -340 -10 -290 -10 {lab=MC}
N -340 -10 -340 40 {lab=MC}
N -170 -30 -90 -30 {lab=D1}
N -140 0 -90 -0 {lab=B}
N -140 30 -90 30 {lab=CLK}
N -30 60 -30 110 {lab=DVSS}
N -30 -110 -30 -60 {lab=DVDD}
N 30 -20 100 -20 {lab=Q1}
N 220 -40 300 -40 {lab=D2}
N 360 -120 360 -80 {lab=DVDD}
N 360 40 360 90 {lab=DVSS}
N 240 0 300 -0 {lab=CLK}
N 30 20 90 20 {lab=MC_out}
N 420 -40 500 -40 {lab=#net1}
N 420 -0 460 0 {lab=#net2}
N 460 0 460 30 {lab=#net2}
N 580 -40 640 -40 {lab=CLK_out}
N 400 -240 480 -240 {lab=#net1}
N 480 -240 480 -40 {lab=#net1}
N 240 -240 320 -240 {lab=#net3}
N -340 -50 -290 -50 {lab=CLK_bar}
N -340 -240 -340 -50 {lab=CLK_bar}
N -340 -240 160 -240 {lab=CLK_bar}
N 40 -60 100 -60 {lab=CLK_bar}
N 40 -240 40 -60 {lab=CLK_bar}
C {xschem/dff_tspc_dual_module_II.sym} -30 0 0 0 {name=x1}
C {sky130_stdcells/and2_1.sym} -230 -30 0 0 {name=x2 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {xschem/dff_tspc_II.sym} 360 -20 0 0 {name=x3}
C {sky130_stdcells/nor2_2.sym} 160 -40 0 0 {name=x4 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_4.sym} 540 -40 0 0 {name=x5 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_4.sym} 360 -240 0 1 {name=x6 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/inv_4.sym} 200 -240 0 1 {name=x7 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {ipin.sym} -460 -220 0 0 {name=p1 lab=MC}
C {ipin.sym} -460 -180 0 0 {name=p2 lab=CLK}
C {ipin.sym} -460 -140 0 0 {name=p3 lab=B}
C {iopin.sym} -480 -320 0 0 {name=p4 lab=DVDD}
C {iopin.sym} -480 -290 0 0 {name=p5 lab=DVSS}
C {lab_wire.sym} -30 -90 0 0 {name=p6 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -30 100 0 0 {name=p7 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -100 30 0 0 {name=p8 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -110 0 0 0 {name=p9 sig_type=std_logic lab=B}
C {lab_wire.sym} -120 -30 0 0 {name=p10 sig_type=std_logic lab=D1}
C {opin.sym} -480 -90 0 0 {name=p11 lab=MC_out}
C {opin.sym} -480 -50 0 0 {name=p12 lab=CLK_out}
C {lab_wire.sym} 600 -40 0 1 {name=p13 sig_type=std_logic lab=CLK_out}
C {lab_wire.sym} 40 20 0 1 {name=p14 sig_type=std_logic lab=MC_out}
C {lab_wire.sym} 70 -20 0 0 {name=p15 sig_type=std_logic lab=Q1}
C {lab_wire.sym} 270 -40 0 0 {name=p16 sig_type=std_logic lab=D2}
C {lab_wire.sym} 270 0 0 0 {name=p17 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 360 -100 0 0 {name=p18 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 360 70 0 0 {name=p19 sig_type=std_logic lab=DVSS}
C {noconn.sym} 460 30 0 0 {name=l1}
C {lab_wire.sym} -340 20 0 0 {name=p20 sig_type=std_logic lab=MC}
C {lab_wire.sym} -170 -240 0 0 {name=p21 sig_type=std_logic lab=CLK_bar}
