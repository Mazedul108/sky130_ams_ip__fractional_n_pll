v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -280 0 -280 40 {lab=inb}
N -280 -90 -280 -60 {lab=DVDD}
N -280 -90 -250 -90 {lab=DVDD}
N -250 -90 -250 -30 {lab=DVDD}
N -280 -30 -250 -30 {lab=DVDD}
N -280 100 -280 120 {lab=DVSS}
N -280 120 -250 120 {lab=DVSS}
N -250 70 -250 120 {lab=DVSS}
N -280 70 -250 70 {lab=DVSS}
N -350 70 -320 70 {lab=in}
N -350 -30 -350 70 {lab=in}
N -350 -30 -320 -30 {lab=in}
N -380 20 -350 20 {lab=in}
N -280 20 -210 20 {lab=inb}
N -80 -130 -80 30 {lab=in_out}
N -80 90 -80 130 {lab=AVSS}
N 140 90 140 140 {lab=AVSS}
N -80 140 140 140 {lab=AVSS}
N -80 130 -80 140 {lab=AVSS}
N 40 60 100 60 {lab=in_out}
N -80 -30 40 60 {lab=in_out}
N 140 -130 140 30 {lab=inb_out}
N -40 60 0 60 {lab=inb_out}
N -0 60 140 -30 {lab=inb_out}
N 180 -160 240 -160 {lab=inb}
N -180 -160 -120 -160 {lab=in}
N -80 -230 -80 -190 {lab=AVDD}
N -80 -230 140 -230 {lab=AVDD}
N 140 -230 140 -190 {lab=AVDD}
N -80 -160 -50 -160 {lab=AVDD}
N -50 -230 -50 -160 {lab=AVDD}
N 100 -160 140 -160 {lab=AVDD}
N 100 -230 100 -160 {lab=AVDD}
N -120 60 -80 60 {lab=AVSS}
N -120 60 -120 140 {lab=AVSS}
N -120 140 -80 140 {lab=AVSS}
N 140 60 180 60 {lab=AVSS}
N 180 60 180 140 {lab=AVSS}
N 140 140 180 140 {lab=AVSS}
N 300 -170 340 -170 {lab=inb_out}
N 300 60 340 60 {lab=inb_out}
N 300 -170 300 60 {lab=inb_out}
N 380 -140 380 30 {lab=#net1}
N 380 -230 380 -200 {lab=AVDD}
N 140 -230 380 -230 {lab=AVDD}
N 380 -170 400 -170 {lab=AVDD}
N 400 -230 400 -170 {lab=AVDD}
N 380 -230 400 -230 {lab=AVDD}
N 380 90 380 140 {lab=AVSS}
N 380 140 420 140 {lab=AVSS}
N 420 60 420 140 {lab=AVSS}
N 380 60 420 60 {lab=AVSS}
N 140 -60 300 -60 {lab=inb_out}
N 540 -170 580 -170 {lab=#net1}
N 540 60 580 60 {lab=#net1}
N 540 -170 540 60 {lab=#net1}
N 620 -140 620 30 {lab=#net2}
N 620 -230 620 -200 {lab=AVDD}
N 620 -170 640 -170 {lab=AVDD}
N 640 -230 640 -170 {lab=AVDD}
N 620 -230 640 -230 {lab=AVDD}
N 620 90 620 140 {lab=AVSS}
N 620 140 660 140 {lab=AVSS}
N 660 60 660 140 {lab=AVSS}
N 620 60 660 60 {lab=AVSS}
N 740 -170 780 -170 {lab=#net2}
N 740 60 780 60 {lab=#net2}
N 740 -170 740 60 {lab=#net2}
N 820 -140 820 30 {lab=out}
N 820 -230 820 -200 {lab=AVDD}
N 820 -170 840 -170 {lab=AVDD}
N 840 -230 840 -170 {lab=AVDD}
N 820 -230 840 -230 {lab=AVDD}
N 820 90 820 140 {lab=AVSS}
N 820 140 860 140 {lab=AVSS}
N 860 60 860 140 {lab=AVSS}
N 820 60 860 60 {lab=AVSS}
N 400 -230 620 -230 {lab=AVDD}
N 640 -230 820 -230 {lab=AVDD}
N 180 140 380 140 {lab=AVSS}
N 420 140 620 140 {lab=AVSS}
N 660 140 820 140 {lab=AVSS}
N 380 -60 540 -60 {lab=#net1}
N 620 -60 740 -60 {lab=#net2}
N 820 -60 910 -60 {lab=out}
C {sky130_fd_pr/pfet_01v8.sym} -300 -30 0 0 {name=M2
W=1
L=0.15
nf=1
mult=10
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -300 70 0 0 {name=M1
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
C {iopin.sym} -420 -280 2 0 {name=p1 lab=DVDD}
C {ipin.sym} -419.6500909112482 -136.3975901897641 0 0 {name=p2 lab=in}
C {opin.sym} -460 -100 0 0 {name=p3 lab=out}
C {lab_wire.sym} -370 20 0 0 {name=p4 sig_type=std_logic lab=in}
C {lab_wire.sym} -260 -90 0 0 {name=p5 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -270 120 2 0 {name=p6 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -230 20 0 0 {name=p7 sig_type=std_logic lab=inb}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -100 -160 0 0 {name=M3
W=2.5
L=0.5
nf=1
mult=12
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 160 -160 0 1 {name=M4
W=2.5
L=0.5
nf=1
mult=12
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -60 60 0 1 {name=M5
W=1
L=0.5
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 120 60 0 0 {name=M6
W=1
L=0.5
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 360 -170 0 0 {name=M7
W=2.5
L=0.5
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 360 60 0 0 {name=M8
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 600 -170 0 0 {name=M9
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 600 60 0 0 {name=M10
W=1
L=0.5
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 800 -170 0 0 {name=M11
W=2.5
L=0.5
nf=1
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 800 60 0 0 {name=M12
W=1
L=0.5
nf=1
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_wire.sym} -170 -160 0 0 {name=p8 sig_type=std_logic lab=in}
C {lab_wire.sym} 210 -160 0 1 {name=p9 sig_type=std_logic lab=inb}
C {lab_wire.sym} -80 -40 0 0 {name=p10 sig_type=std_logic lab=in_out}
C {lab_wire.sym} 140 -70 0 0 {name=p11 sig_type=std_logic lab=inb_out}
C {lab_wire.sym} 880 -60 1 0 {name=p12 sig_type=std_logic lab=out}
C {lab_wire.sym} 310 -230 0 0 {name=p13 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 290 140 2 0 {name=p14 sig_type=std_logic lab=AVSS}
C {iopin.sym} -420 -250 2 0 {name=p15 lab=DVSS}
C {iopin.sym} -420 -220 2 0 {name=p16 lab=AVDD}
C {iopin.sym} -420 -180 2 0 {name=p17 lab=AVSS}
