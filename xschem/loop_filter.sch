v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -60 -100 -60 -60 {lab=load}
N -60 -100 100 -100 {lab=load}
N 100 -100 100 -0 {lab=load}
N -60 -0 -60 60 {lab=#net1}
N -60 120 -60 150 {lab=AVSS}
N -60 150 100 150 {lab=AVSS}
N 100 60 100 150 {lab=AVSS}
N -140 -30 -80 -30 {lab=AVSS}
C {sky130_fd_pr/res_high_po_0p35.sym} -60 -30 0 0 {name=R1
L=17.6
model=res_high_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} -60 90 0 0 {name=C1 model=cap_mim_m3_1 W=1 L=1 MF=1811.5 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 100 30 0 0 {name=C2 model=cap_mim_m3_1 W=1 L=1 MF=1449.4 spiceprefix=X}
C {lab_wire.sym} 20 -100 0 0 {name=p1 sig_type=std_logic lab=load}
C {lab_wire.sym} 20 150 2 1 {name=p2 sig_type=std_logic lab=AVSS}
C {iopin.sym} -270 -80 0 0 {name=p3 lab=AVSS}
C {ipin.sym} -250 -40 0 0 {name=p4 lab=load}
C {lab_wire.sym} -100 -30 2 1 {name=p5 sig_type=std_logic lab=AVSS}
