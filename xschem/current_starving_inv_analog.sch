v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -110 -0 -70 {lab=#net1}
N -0 -200 0 -170 {lab=AVDD}
N -0 -200 40 -200 {lab=AVDD}
N 40 -200 40 -140 {lab=AVDD}
N 0 -140 40 -140 {lab=AVDD}
N -0 -40 40 -40 {lab=AVDD}
N 40 -140 40 -40 {lab=AVDD}
N -100 -140 -40 -140 {lab=Vbp}
N -0 -10 -0 30 {lab=OUT}
N -0 90 -0 130 {lab=#net2}
N -0 190 -0 220 {lab=AVSS}
N -0 220 40 220 {lab=AVSS}
N 40 160 40 220 {lab=AVSS}
N 0 160 40 160 {lab=AVSS}
N -0 60 40 60 {lab=AVSS}
N 40 60 40 160 {lab=AVSS}
N -100 160 -40 160 {lab=Vbn}
N -80 60 -40 60 {lab=IN}
N -80 -40 -80 60 {lab=IN}
N -80 -40 -40 -40 {lab=IN}
N 0 0 100 0 {lab=OUT}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -20 160 0 0 {name=M1
W=1
L=1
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -20 60 0 0 {name=M2
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -20 -40 0 0 {name=M3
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -20 -140 0 0 {name=M4
W=2.5
L=1
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {ipin.sym} -220 -30 0 0 {name=p1 lab=IN}
C {iopin.sym} -240 -110 0 0 {name=p2 lab=AVDD}
C {opin.sym} -240 -70 0 0 {name=p3 lab=OUT}
C {iopin.sym} -240 -140 0 0 {name=p4 lab=AVSS}
C {lab_wire.sym} 30 -200 0 0 {name=p5 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 30 220 2 1 {name=p6 sig_type=std_logic lab=AVSS}
C {ipin.sym} -220 0 0 0 {name=p7 lab=Vbp}
C {ipin.sym} -220 30 0 0 {name=p8 lab=Vbn}
C {lab_wire.sym} -70 -140 0 0 {name=p9 sig_type=std_logic lab=Vbp}
C {lab_wire.sym} -70 160 0 0 {name=p10 sig_type=std_logic lab=Vbn}
C {lab_wire.sym} -80 10 0 0 {name=p11 sig_type=std_logic lab=IN}
C {lab_wire.sym} 70 0 0 1 {name=p12 sig_type=std_logic lab=OUT}
