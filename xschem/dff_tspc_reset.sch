v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
P 4 1 60 40 {}
P 4 1 -490 -330 {}
N 30 80 30 180 {lab=#net1}
N 30 240 30 280 {lab=DVSS}
N 30 280 70 280 {lab=DVSS}
N 70 210 70 280 {lab=DVSS}
N 30 210 70 210 {lab=DVSS}
N -60 210 -10 210 {lab=CLK}
N 30 50 80 50 {lab=DVSS}
N -50 -70 -10 -70 {lab=A}
N -50 -70 -50 50 {lab=A}
N -50 50 -10 50 {lab=A}
N 30 -40 30 20 {lab=B}
N 30 -70 80 -70 {lab=DVDD}
N 30 -160 30 -100 {lab=#net2}
N -60 -190 -10 -190 {lab=CLK}
N 30 -260 30 -220 {lab=DVDD}
N 70 -260 70 -190 {lab=DVDD}
N 30 -190 70 -190 {lab=DVDD}
N -220 280 30 280 {lab=DVSS}
N -220 240 -220 280 {lab=DVSS}
N -220 210 -190 210 {lab=DVSS}
N -190 210 -190 280 {lab=DVSS}
N -220 80 -220 180 {lab=A}
N -220 -150 -220 20 {lab=#net3}
N -220 50 -180 50 {lab=DVDD}
N -310 50 -260 50 {lab=CLK}
N -330 -180 -260 -180 {lab=D}
N -330 -180 -330 210 {lab=D}
N -330 210 -300 210 {lab=D}
N -300 210 -260 210 {lab=D}
N -220 -260 -220 -210 {lab=DVDD}
N -220 -260 30 -260 {lab=DVDD}
N 30 -260 70 -260 {lab=DVDD}
N -220 -180 -180 -180 {lab=DVDD}
N -180 -260 -180 -180 {lab=DVDD}
N 240 240 240 280 {lab=DVSS}
N 70 280 240 280 {lab=DVSS}
N 240 210 270 210 {lab=DVSS}
N 270 210 270 280 {lab=DVSS}
N 240 280 270 280 {lab=DVSS}
N 140 210 200 210 {lab=reset}
N 30 -10 240 -10 {lab=B}
N 240 -10 240 180 {lab=B}
N 460 240 460 280 {lab=DVSS}
N 270 280 460 280 {lab=DVSS}
N 460 280 490 280 {lab=DVSS}
N 490 210 490 280 {lab=DVSS}
N 460 210 490 210 {lab=DVSS}
N 370 -190 420 -190 {lab=B}
N 370 -190 370 210 {lab=B}
N 370 210 420 210 {lab=B}
N 460 80 460 180 {lab=#net4}
N 460 -160 460 20 {lab=Q_bar}
N 70 -260 460 -260 {lab=DVDD}
N 460 -260 460 -220 {lab=DVDD}
N 460 -190 500 -190 {lab=DVDD}
N 500 -260 500 -190 {lab=DVDD}
N 460 -260 500 -260 {lab=DVDD}
N 460 50 490 50 {lab=DVSS}
N 490 50 490 210 {lab=DVSS}
N 380 50 420 50 {lab=CLK}
N 240 -10 370 -10 {lab=B}
N -220 130 -120 130 {lab=A}
N -120 -0 -120 130 {lab=A}
N -120 -0 -50 0 {lab=A}
N 460 -10 590 -10 {lab=Q_bar}
N -380 20 -330 20 {lab=D}
N 670 -10 730 -10 {lab=Q}
C {sky130_fd_pr/nfet_01v8.sym} 10 50 0 0 {name=M2
W=0.42
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 10 210 0 0 {name=M3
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
C {sky130_fd_pr/nfet_01v8.sym} -240 210 0 0 {name=M4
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
C {sky130_fd_pr/nfet_01v8.sym} 220 210 0 0 {name=M5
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
C {sky130_fd_pr/nfet_01v8.sym} 440 210 0 0 {name=M6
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
C {sky130_fd_pr/nfet_01v8.sym} 440 50 0 0 {name=M7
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
C {sky130_fd_pr/pfet_01v8.sym} 10 -70 0 0 {name=M9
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
C {sky130_fd_pr/pfet_01v8.sym} -240 -180 0 0 {name=M10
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
C {sky130_fd_pr/pfet_01v8.sym} 10 -190 0 0 {name=M11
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
C {sky130_fd_pr/pfet_01v8.sym} 440 -190 0 0 {name=M12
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
C {sky130_fd_pr/pfet_01v8.sym} -240 50 0 0 {name=M13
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
C {lab_wire.sym} -370 20 0 0 {name=p2 sig_type=std_logic lab=D}
C {lab_wire.sym} -110 0 0 0 {name=p4 sig_type=std_logic lab=A}
C {lab_wire.sym} 370 -40 0 0 {name=p5 sig_type=std_logic lab=B}
C {ipin.sym} -470 -250 0 0 {name=p8 lab=DVSS}
C {lab_wire.sym} -50 -190 1 0 {name=p3 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 160 210 1 0 {name=p12 sig_type=std_logic lab=reset
W=0.42}
C {ipin.sym} -470 -290 0 0 {name=p6 lab=DVDD}
C {lab_wire.sym} 120 -260 1 0 {name=p7 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 120 280 3 0 {name=p13 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 70 50 3 0 {name=p16 sig_type=std_logic lab=DVSS}
C {ipin.sym} -470 -210 0 0 {name=p17 lab=D}
C {ipin.sym} -470 -170 0 0 {name=p18 lab=CLK}
C {ipin.sym} -470 -130 0 0 {name=p19 lab=reset}
C {lab_wire.sym} 530 -10 1 0 {name=p21 sig_type=std_logic lab=Q_bar}
C {opin.sym} -490 -90 0 0 {name=p22 lab=Q}
C {lab_wire.sym} 70 -70 1 0 {name=p15 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -190 50 1 0 {name=p14 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -290 50 1 0 {name=p9 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -40 210 1 0 {name=p10 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 390 50 1 0 {name=p11 sig_type=std_logic lab=CLK}
C {sky130_stdcells/inv_4.sym} 630 -10 0 0 {name=x1 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_wire.sym} 700 -10 1 0 {name=p1 sig_type=std_logic lab=Q}
