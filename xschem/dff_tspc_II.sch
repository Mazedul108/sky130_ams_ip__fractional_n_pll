v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -340 -130 -280 -130 {lab=D}
N -340 -130 -340 110 {lab=D}
N -340 110 -280 110 {lab=D}
N -240 0 -240 80 {lab=A}
N -240 -100 -240 -60 {lab=#net1}
N -240 -200 -240 -160 {lab=DVDD}
N -240 -200 180 -200 {lab=DVDD}
N 230 -200 230 -160 {lab=DVDD}
N -40 -200 -40 -160 {lab=DVDD}
N -240 -130 -210 -130 {lab=DVDD}
N -210 -200 -210 -130 {lab=DVDD}
N -240 -30 -210 -30 {lab=DVDD}
N -210 -130 -210 -30 {lab=DVDD}
N -320 -30 -280 -30 {lab=CLK}
N -240 140 -240 180 {lab=DVSS}
N -240 180 -210 180 {lab=DVSS}
N -210 110 -210 180 {lab=DVSS}
N -240 110 -210 110 {lab=DVSS}
N -40 140 -40 180 {lab=DVSS}
N -210 180 -40 180 {lab=DVSS}
N -40 110 -10 110 {lab=DVSS}
N -10 110 -10 180 {lab=DVSS}
N -40 180 -10 180 {lab=DVSS}
N -40 0 -40 80 {lab=#net2}
N -40 -100 -40 -60 {lab=B}
N -120 -30 -80 -30 {lab=A}
N -120 -30 -120 40 {lab=A}
N -240 40 -120 40 {lab=A}
N -40 -130 0 -130 {lab=DVDD}
N 0 -200 0 -130 {lab=DVDD}
N 230 -100 230 -60 {lab=Q_bar}
N 230 -130 260 -130 {lab=DVDD}
N 260 -200 260 -130 {lab=DVDD}
N 230 -200 260 -200 {lab=DVDD}
N 230 -30 260 -30 {lab=DVSS}
N 100 -130 140 -130 {lab=B}
N 100 -130 100 110 {lab=B}
N 100 110 140 110 {lab=B}
N 230 0 230 80 {lab=#net3}
N 230 140 230 180 {lab=DVSS}
N -10 180 180 180 {lab=DVSS}
N -40 -80 100 -80 {lab=B}
N 230 110 260 110 {lab=DVSS}
N 260 110 260 180 {lab=DVSS}
N 230 180 260 180 {lab=DVSS}
N 260 -30 260 110 {lab=DVSS}
N -40 -30 -10 -30 {lab=DVSS}
N -10 -30 -10 110 {lab=DVSS}
N -140 110 -80 110 {lab=CLK}
N -140 -130 -80 -130 {lab=CLK}
N 180 -200 230 -200 {lab=DVDD}
N 140 -130 190 -130 {lab=B}
N 140 110 190 110 {lab=B}
N 130 -30 190 -30 {lab=CLK}
N 180 180 230 180 {lab=DVSS}
N 230 -80 320 -80 {lab=Q_bar}
N -420 -10 -340 -10 {lab=D}
N 400 -80 440 -80 {lab=Q}
C {sky130_fd_pr/pfet_01v8.sym} -260 -130 0 0 {name=M1
W=0.55
L=0.30
nf=1
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -260 -30 0 0 {name=M2
W=0.55
L=0.30
nf=1
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -60 -130 0 0 {name=M3
W=0.55
L=0.30
nf=1
mult=16
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 210 -130 0 0 {name=M4
W=0.55
L=0.30
nf=1
mult=16
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -260 110 0 0 {name=M5
W=0.42
L=0.15
nf=1 
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -60 110 0 0 {name=M6
W=0.42
L=0.15
nf=1 
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -60 -30 0 0 {name=M7
W=0.42
L=0.15
nf=1 
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 210 -30 0 0 {name=M8
W=0.42
L=0.15
nf=1 
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 210 110 0 0 {name=M9
W=0.42
L=0.15
nf=1 
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_stdcells/inv_4.sym} 360 -80 0 0 {name=x1 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {iopin.sym} -560 -260 0 0 {name=p1 lab=DVDD}
C {ipin.sym} -510 -200 0 0 {name=p2 lab=D}
C {lab_wire.sym} -110 -130 0 0 {name=p3 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -110 110 0 0 {name=p4 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -300 -30 0 0 {name=p5 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 160 -30 0 0 {name=p6 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -390 -10 0 0 {name=p7 sig_type=std_logic lab=D}
C {lab_wire.sym} -140 40 0 0 {name=p8 sig_type=std_logic lab=A}
C {lab_wire.sym} 70 -80 0 0 {name=p9 sig_type=std_logic lab=B}
C {lab_wire.sym} 300 -80 0 0 {name=p10 sig_type=std_logic lab=Q_bar}
C {lab_wire.sym} 420 -80 0 1 {name=p11 sig_type=std_logic lab=Q}
C {lab_wire.sym} -70 -200 0 0 {name=p12 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 90 180 0 0 {name=p13 sig_type=std_logic lab=DVSS}
C {iopin.sym} -560 -230 0 0 {name=p14 lab=DVSS}
C {ipin.sym} -510 -170 0 0 {name=p15 lab=CLK}
C {opin.sym} -530 -130 0 0 {name=p16 lab=Q}
C {opin.sym} -530 -90 0 0 {name=p17 lab=Q_bar}
