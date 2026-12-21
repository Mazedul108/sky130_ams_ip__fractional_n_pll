v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -60 -110 60 -110 {lab=#net1}
N -100 -180 -100 -140 {lab=AVDD}
N -100 -180 100 -180 {lab=AVDD}
N 100 -180 100 -140 {lab=AVDD}
N -100 -80 -100 20 {lab=#net1}
N -100 -40 -20 -40 {lab=#net1}
N -20 -110 -20 -40 {lab=#net1}
N -140 -110 -100 -110 {lab=AVDD}
N -140 -180 -140 -110 {lab=AVDD}
N -140 -180 -100 -180 {lab=AVDD}
N 100 -110 140 -110 {lab=AVDD}
N 140 -180 140 -110 {lab=AVDD}
N 100 -180 140 -180 {lab=AVDD}
N 100 -80 100 20 {lab=#net2}
N -100 80 -100 120 {lab=#net3}
N -100 120 100 120 {lab=#net3}
N 100 80 100 120 {lab=#net3}
N -20 120 -20 140 {lab=#net3}
N -200 50 -140 50 {lab=Vinn}
N 140 50 200 50 {lab=Vinp}
N -20 200 -20 240 {lab=AVSS}
N -20 240 -0 240 {lab=AVSS}
N -0 170 -0 240 {lab=AVSS}
N -20 170 0 170 {lab=AVSS}
N -200 170 -60 170 {lab=IDC}
N 100 -50 220 -50 {lab=#net2}
N 220 -110 220 -50 {lab=#net2}
N 220 -110 320 -110 {lab=#net2}
N 360 -180 360 -140 {lab=AVDD}
N 140 -180 360 -180 {lab=AVDD}
N 360 -80 360 140 {lab=Vout}
N 360 200 360 230 {lab=AVSS}
N 360 230 380 230 {lab=AVSS}
N 380 170 380 230 {lab=AVSS}
N 360 170 380 170 {lab=AVSS}
N 100 170 320 170 {lab=IDC}
N 100 170 100 220 {lab=IDC}
N -120 220 100 220 {lab=IDC}
N -120 170 -120 220 {lab=IDC}
N -100 50 100 50 {lab=AVSS}
N 100 -20 150 -20 {lab=#net2}
N 210 -20 260 -20 {lab=#net4}
N 320 -20 360 -20 {lab=Vout}
N 360 10 460 10 {lab=Vout}
N 360 -110 400 -110 {lab=AVDD}
N 400 -180 400 -110 {lab=AVDD}
N 360 -180 400 -180 {lab=AVDD}
N -340 170 -200 170 {lab=IDC}
N -380 200 -380 240 {lab=#net5}
N -420 240 -380 240 {lab=#net5}
N -420 170 -420 240 {lab=#net5}
N -420 170 -380 170 {lab=#net5}
N -380 50 -380 140 {lab=IDC}
N -380 110 -320 110 {lab=IDC}
N -320 110 -320 170 {lab=IDC}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -80 -110 0 1 {name=M1
W=0.75
L=1
nf=1
mult=6
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 80 -110 0 0 {name=M2
W=0.75
L=1
nf=1
mult=6
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 340 -110 0 0 {name=M3
W=0.75
L=1
nf=1
mult=64
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -120 50 0 0 {name=M4
W=0.75
L=1
nf=1
mult=12
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 120 50 0 1 {name=M5
W=0.75
L=1
nf=1
mult=12
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -40 170 0 0 {name=M6
W=0.75
L=1
nf=1
mult=16
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 340 170 0 0 {name=M7
W=0.75
L=1
nf=1
mult=64
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_wire.sym} 180 50 0 1 {name=p1 sig_type=std_logic lab=Vinp}
C {lab_wire.sym} -180 50 0 0 {name=p2 sig_type=std_logic lab=Vinn}
C {lab_wire.sym} 10 -180 0 0 {name=p4 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -10 240 2 0 {name=p5 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} 370 230 2 0 {name=p6 sig_type=std_logic lab=AVSS}
C {sky130_fd_pr/cap_mim_m3_1.sym} 290 -20 3 0 {name=C1 model=cap_mim_m3_1 W=1 L=1 MF=365 spiceprefix=X}
C {lab_wire.sym} 430 10 0 1 {name=p7 sig_type=std_logic lab=Vout}
C {ipin.sym} -280 -90 0 0 {name=p8 lab=Vinp}
C {ipin.sym} -280 -60 0 0 {name=p9 lab=Vinn}
C {iopin.sym} -300 -120 0 0 {name=p10 lab=AVSS}
C {iopin.sym} -300 -160 0 0 {name=p11 lab=AVDD}
C {opin.sym} -300 10 0 0 {name=p12 lab=Vout}
C {sky130_fd_pr/res_high_po_0p35.sym} 180 -20 3 0 {name=R1
L=5.9
model=res_high_po_0p35
spiceprefix=X
mult=2}
C {lab_wire.sym} 0 50 0 0 {name=p13 sig_type=std_logic lab=AVSS}
C {ipin.sym} -280 -30 0 0 {name=p14 lab=IDC}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -360 170 0 1 {name=M8
W=0.75
L=1
nf=1
mult=16
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_wire.sym} -380 60 0 0 {name=p3 sig_type=std_logic lab=IDC}
C {lab_wire.sym} -400 240 2 0 {name=p15 sig_type=std_logic lab=AVSS}
