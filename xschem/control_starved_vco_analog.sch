v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -80 -220 -80 -180 {lab=AVDD}
N -80 -220 360 -220 {lab=AVDD}
N 360 -220 360 -130 {lab=AVDD}
N 360 -100 380 -100 {lab=AVDD}
N 380 -220 380 -100 {lab=AVDD}
N 360 -220 380 -220 {lab=AVDD}
N -80 -150 -50 -150 {lab=AVDD}
N -50 -220 -50 -150 {lab=AVDD}
N -80 -120 -80 70 {lab=Vbp}
N -80 130 -80 180 {lab=AVSS}
N -80 180 -40 180 {lab=AVSS}
N -40 100 -40 180 {lab=AVSS}
N -80 100 -40 100 {lab=AVSS}
N 100 130 100 180 {lab=AVSS}
N -40 180 100 180 {lab=AVSS}
N 100 100 140 100 {lab=AVSS}
N 140 100 140 180 {lab=AVSS}
N 100 180 140 180 {lab=AVSS}
N 360 130 360 180 {lab=AVSS}
N 140 180 360 180 {lab=AVSS}
N 360 100 400 100 {lab=AVSS}
N 400 100 400 180 {lab=AVSS}
N 360 180 400 180 {lab=AVSS}
N 260 100 320 100 {lab=Vbn}
N 260 40 260 100 {lab=Vbn}
N 260 40 360 40 {lab=Vbn}
N 360 40 360 70 {lab=Vbn}
N 360 -70 360 40 {lab=Vbn}
N -80 -100 320 -100 {lab=Vbp}
N -160 -150 -120 -150 {lab=Vbp}
N -160 -150 -160 -90 {lab=Vbp}
N -160 -90 -80 -90 {lab=Vbp}
N 100 -20 100 70 {lab=Vbp}
N -80 -20 100 -20 {lab=Vbp}
N -180 100 -120 100 {lab=Vctrl}
N 0 100 60 100 {lab=iref}
N -260 100 -220 100 {lab=iref}
N -220 40 -220 100 {lab=iref}
N -300 40 -220 40 {lab=iref}
N -300 40 -300 70 {lab=iref}
N -300 -20 -300 40 {lab=iref}
N -300 130 -300 180 {lab=AVSS}
N -300 180 -80 180 {lab=AVSS}
N -340 100 -300 100 {lab=AVSS}
N -340 100 -340 180 {lab=AVSS}
N -340 180 -300 180 {lab=AVSS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -280 100 0 1 {name=M1
W=1
L=1
nf=1
mult=10
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -100 100 0 0 {name=M2
W=1
L=3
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 80 100 0 0 {name=M3
W=1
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 340 100 0 0 {name=M4
W=1
L=1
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -100 -150 0 0 {name=M5
W=2.5
L=1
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 340 -100 0 0 {name=M6
W=2.5
L=1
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
C {iopin.sym} -480 -240 0 0 {name=p1 lab=AVDD}
C {iopin.sym} -480 -210 0 0 {name=p2 lab=AVSS}
C {ipin.sym} -430 -170 0 0 {name=p3 lab=iref}
C {opin.sym} -450 -100 0 0 {name=p4 lab=Vbp}
C {ipin.sym} -430 -140 0 0 {name=p5 lab=Vctrl}
C {opin.sym} -450 -70 0 0 {name=p6 lab=Vbn}
C {lab_wire.sym} 120 -220 0 0 {name=p7 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 60 180 2 1 {name=p8 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -300 0 3 1 {name=p9 sig_type=std_logic lab=iref}
C {lab_wire.sym} -140 100 0 0 {name=p10 sig_type=std_logic lab=Vctrl}
C {lab_wire.sym} 40 100 0 0 {name=p11 sig_type=std_logic lab=iref}
C {lab_wire.sym} 40 -100 0 0 {name=p12 sig_type=std_logic lab=Vbp}
C {lab_wire.sym} 300 40 0 0 {name=p13 sig_type=std_logic lab=Vbn}
