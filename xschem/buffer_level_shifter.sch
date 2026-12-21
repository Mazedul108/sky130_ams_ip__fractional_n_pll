v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -160 -180 -160 -140 {lab=AVDD}
N -130 -180 -130 -110 {lab=AVDD}
N -160 -80 -160 50 {lab=A}
N -240 -110 -200 -110 {lab=IN}
N -240 -110 -240 80 {lab=IN}
N -240 80 -200 80 {lab=IN}
N -160 110 -160 150 {lab=AVSS}
N -160 150 -130 150 {lab=AVSS}
N -130 80 -130 150 {lab=AVSS}
N -160 80 -130 80 {lab=AVSS}
N -160 -110 -130 -110 {lab=AVDD}
N -160 -180 -130 -180 {lab=AVDD}
N -80 -110 -40 -110 {lab=A}
N -80 -110 -80 80 {lab=A}
N -80 80 -40 80 {lab=A}
N -0 -80 -0 50 {lab=B}
N -0 -180 -0 -140 {lab=DVDD}
N -0 -180 30 -180 {lab=DVDD}
N 30 -180 30 -110 {lab=DVDD}
N 0 -110 30 -110 {lab=DVDD}
N -0 110 -0 150 {lab=DVSS}
N -0 150 30 150 {lab=DVSS}
N 30 80 30 150 {lab=DVSS}
N 0 80 30 80 {lab=DVSS}
N -160 -20 -80 -20 {lab=A}
N 120 -110 160 -110 {lab=B}
N 120 -110 120 80 {lab=B}
N 120 80 160 80 {lab=B}
N 200 -80 200 50 {lab=C}
N 200 -180 200 -140 {lab=DVDD}
N 200 -180 230 -180 {lab=DVDD}
N 230 -180 230 -110 {lab=DVDD}
N 200 -110 230 -110 {lab=DVDD}
N 200 110 200 150 {lab=DVSS}
N 200 150 230 150 {lab=DVSS}
N 230 80 230 150 {lab=DVSS}
N 200 80 230 80 {lab=DVSS}
N -0 -20 120 -20 {lab=B}
N 300 -110 340 -110 {lab=C}
N 300 -110 300 80 {lab=C}
N 300 80 340 80 {lab=C}
N 380 -80 380 50 {lab=OUT}
N 380 -180 380 -140 {lab=DVDD}
N 380 -180 410 -180 {lab=DVDD}
N 410 -180 410 -110 {lab=DVDD}
N 380 -110 410 -110 {lab=DVDD}
N 380 110 380 150 {lab=DVSS}
N 380 150 410 150 {lab=DVSS}
N 410 80 410 150 {lab=DVSS}
N 380 80 410 80 {lab=DVSS}
N 200 -20 300 -20 {lab=C}
N 380 -20 460 -20 {lab=OUT}
N -300 -20 -240 -20 {lab=IN}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -180 -110 0 0 {name=M1
W=2.5
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -20 -110 0 0 {name=M2
W=2.5
L=0.5
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -180 80 0 0 {name=M3
W=1
L=0.5
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -20 80 0 0 {name=M4
W=1
L=0.5
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 180 80 0 0 {name=M7
W=1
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
C {sky130_fd_pr/nfet_01v8.sym} 360 80 0 0 {name=M8
W=1
L=0.15
nf=1 
mult=6
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 180 -110 0 0 {name=M5
W=2.5
L=0.15
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 360 -110 0 0 {name=M6
W=2.5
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
C {ipin.sym} -420 -60 0 0 {name=p1 lab=IN}
C {iopin.sym} -450 -190 0 0 {name=p2 lab=AVDD}
C {iopin.sym} -450 -160 0 0 {name=p3 lab=AVSS}
C {iopin.sym} -450 -130 0 0 {name=p4 lab=DVDD}
C {iopin.sym} -450 -100 0 0 {name=p5 lab=DVSS}
C {opin.sym} -440 -20 0 0 {name=p6 lab=OUT}
C {lab_wire.sym} -280 -20 0 0 {name=p7 sig_type=std_logic lab=IN}
C {lab_wire.sym} -140 -180 0 0 {name=p8 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 20 -180 0 0 {name=p9 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 220 -180 0 0 {name=p10 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 400 -180 0 0 {name=p11 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -140 150 2 1 {name=p12 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} 20 150 2 1 {name=p13 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 210 150 2 1 {name=p14 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 400 150 2 1 {name=p15 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} 440 -20 0 1 {name=p16 sig_type=std_logic lab=OUT}
C {lab_wire.sym} -120 -20 0 0 {name=p17 sig_type=std_logic lab=A}
C {lab_wire.sym} 60 -20 0 0 {name=p18 sig_type=std_logic lab=B}
C {lab_wire.sym} 260 -20 0 0 {name=p19 sig_type=std_logic lab=C}
