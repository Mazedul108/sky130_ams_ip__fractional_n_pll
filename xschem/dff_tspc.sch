v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -240 -90 -180 -90 {lab=D}
N -240 -90 -240 150 {lab=D}
N -240 150 -180 150 {lab=D}
N -140 40 -140 120 {lab=A}
N -140 -60 -140 -20 {lab=#net1}
N -140 -160 -140 -120 {lab=DVDD}
N -140 -160 280 -160 {lab=DVDD}
N 330 -160 330 -120 {lab=DVDD}
N 60 -160 60 -120 {lab=DVDD}
N -140 -90 -110 -90 {lab=DVDD}
N -110 -160 -110 -90 {lab=DVDD}
N -140 10 -110 10 {lab=DVDD}
N -110 -90 -110 10 {lab=DVDD}
N -220 10 -180 10 {lab=CLK}
N -140 180 -140 220 {lab=DVSS}
N -140 220 -110 220 {lab=DVSS}
N -110 150 -110 220 {lab=DVSS}
N -140 150 -110 150 {lab=DVSS}
N 60 180 60 220 {lab=DVSS}
N -110 220 60 220 {lab=DVSS}
N 60 150 90 150 {lab=DVSS}
N 90 150 90 220 {lab=DVSS}
N 60 220 90 220 {lab=DVSS}
N 60 40 60 120 {lab=#net2}
N 60 -60 60 -20 {lab=B}
N -20 10 20 10 {lab=A}
N -20 10 -20 80 {lab=A}
N -140 80 -20 80 {lab=A}
N 60 -90 100 -90 {lab=DVDD}
N 100 -160 100 -90 {lab=DVDD}
N 330 -60 330 -20 {lab=Q_bar}
N 330 -90 360 -90 {lab=DVDD}
N 360 -160 360 -90 {lab=DVDD}
N 330 -160 360 -160 {lab=DVDD}
N 330 10 360 10 {lab=DVSS}
N 200 -90 240 -90 {lab=B}
N 200 -90 200 150 {lab=B}
N 200 150 240 150 {lab=B}
N 330 40 330 120 {lab=#net3}
N 330 180 330 220 {lab=DVSS}
N 90 220 280 220 {lab=DVSS}
N 60 -40 200 -40 {lab=B}
N 330 150 360 150 {lab=DVSS}
N 360 150 360 220 {lab=DVSS}
N 330 220 360 220 {lab=DVSS}
N 360 10 360 150 {lab=DVSS}
N 60 10 90 10 {lab=DVSS}
N 90 10 90 150 {lab=DVSS}
N -40 150 20 150 {lab=CLK}
N -40 -90 20 -90 {lab=CLK}
N 280 -160 330 -160 {lab=DVDD}
N 240 -90 290 -90 {lab=B}
N 240 150 290 150 {lab=B}
N 230 10 290 10 {lab=CLK}
N 280 220 330 220 {lab=DVSS}
N 330 -40 420 -40 {lab=Q_bar}
N -320 30 -240 30 {lab=D}
N 500 -40 540 -40 {lab=Q}
C {sky130_fd_pr/pfet_01v8.sym} -160 -90 0 0 {name=M1
W=0.55
L=0.15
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
C {sky130_fd_pr/pfet_01v8.sym} -160 10 0 0 {name=M2
W=0.55
L=0.15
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
C {sky130_fd_pr/pfet_01v8.sym} 40 -90 0 0 {name=M3
W=0.55
L=0.15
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
C {sky130_fd_pr/pfet_01v8.sym} 310 -90 0 0 {name=M4
W=0.55
L=0.15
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
C {sky130_fd_pr/nfet_01v8.sym} -160 150 0 0 {name=M5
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
C {sky130_fd_pr/nfet_01v8.sym} 40 150 0 0 {name=M6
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
C {sky130_fd_pr/nfet_01v8.sym} 40 10 0 0 {name=M7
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
C {sky130_fd_pr/nfet_01v8.sym} 310 10 0 0 {name=M8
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
C {sky130_fd_pr/nfet_01v8.sym} 310 150 0 0 {name=M9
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
C {sky130_stdcells/inv_4.sym} 460 -40 0 0 {name=x1 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {iopin.sym} -460 -220 0 0 {name=p1 lab=DVDD}
C {ipin.sym} -410 -160 0 0 {name=p2 lab=D}
C {lab_wire.sym} -10 -90 0 0 {name=p3 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -10 150 0 0 {name=p4 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -200 10 0 0 {name=p5 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 260 10 0 0 {name=p6 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -290 30 0 0 {name=p7 sig_type=std_logic lab=D}
C {lab_wire.sym} -40 80 0 0 {name=p8 sig_type=std_logic lab=A}
C {lab_wire.sym} 170 -40 0 0 {name=p9 sig_type=std_logic lab=B}
C {lab_wire.sym} 400 -40 0 0 {name=p10 sig_type=std_logic lab=Q_bar}
C {lab_wire.sym} 520 -40 0 1 {name=p11 sig_type=std_logic lab=Q}
C {lab_wire.sym} 30 -160 0 0 {name=p12 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 190 220 0 0 {name=p13 sig_type=std_logic lab=DVSS}
C {iopin.sym} -460 -190 0 0 {name=p14 lab=DVSS}
C {ipin.sym} -410 -130 0 0 {name=p15 lab=CLK}
C {opin.sym} -430 -90 0 0 {name=p16 lab=Q}
C {opin.sym} -430 -50 0 0 {name=p17 lab=Q_bar}
