v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -490 60 -490 100 {lab=inb}
N -490 -30 -490 0 {lab=DVDD}
N -490 -30 -460 -30 {lab=DVDD}
N -460 -30 -460 30 {lab=DVDD}
N -490 30 -460 30 {lab=DVDD}
N -490 160 -490 180 {lab=DVSS}
N -490 180 -460 180 {lab=DVSS}
N -460 130 -460 180 {lab=DVSS}
N -490 130 -460 130 {lab=DVSS}
N -560 130 -530 130 {lab=in}
N -560 30 -560 130 {lab=in}
N -560 30 -530 30 {lab=in}
N -590 80 -560 80 {lab=in}
N -490 80 -420 80 {lab=inb}
N -290 -70 -290 90 {lab=in_out}
N -290 150 -290 190 {lab=AVSS}
N -70 150 -70 200 {lab=AVSS}
N -290 200 -70 200 {lab=AVSS}
N -290 190 -290 200 {lab=AVSS}
N -170 120 -110 120 {lab=in_out}
N -290 30 -170 120 {lab=in_out}
N -70 -70 -70 90 {lab=inb_out}
N -250 120 -210 120 {lab=inb_out}
N -210 120 -70 30 {lab=inb_out}
N -30 -100 30 -100 {lab=inb}
N -390 -100 -330 -100 {lab=in}
N -290 -170 -290 -130 {lab=AVDD}
N -290 -170 -70 -170 {lab=AVDD}
N -70 -170 -70 -130 {lab=AVDD}
N -290 -100 -260 -100 {lab=AVDD}
N -260 -170 -260 -100 {lab=AVDD}
N -110 -100 -70 -100 {lab=AVDD}
N -110 -170 -110 -100 {lab=AVDD}
N -330 120 -290 120 {lab=AVSS}
N -330 120 -330 200 {lab=AVSS}
N -330 200 -290 200 {lab=AVSS}
N -70 120 -30 120 {lab=AVSS}
N -30 120 -30 200 {lab=AVSS}
N -70 200 -30 200 {lab=AVSS}
N 90 -110 130 -110 {lab=in_out}
N 90 120 130 120 {lab=in_out}
N 90 -110 90 120 {lab=in_out}
N 170 -80 170 90 {lab=#net1}
N 170 -170 170 -140 {lab=AVDD}
N -70 -170 170 -170 {lab=AVDD}
N 170 -110 190 -110 {lab=AVDD}
N 190 -170 190 -110 {lab=AVDD}
N 170 -170 190 -170 {lab=AVDD}
N 170 150 170 200 {lab=AVSS}
N 170 200 210 200 {lab=AVSS}
N 210 120 210 200 {lab=AVSS}
N 170 120 210 120 {lab=AVSS}
N 330 -110 370 -110 {lab=#net1}
N 330 120 370 120 {lab=#net1}
N 330 -110 330 120 {lab=#net1}
N 410 -80 410 90 {lab=#net2}
N 410 -170 410 -140 {lab=AVDD}
N 410 -110 430 -110 {lab=AVDD}
N 430 -170 430 -110 {lab=AVDD}
N 410 -170 430 -170 {lab=AVDD}
N 410 150 410 200 {lab=AVSS}
N 410 200 450 200 {lab=AVSS}
N 450 120 450 200 {lab=AVSS}
N 410 120 450 120 {lab=AVSS}
N 530 -110 570 -110 {lab=#net2}
N 530 120 570 120 {lab=#net2}
N 530 -110 530 120 {lab=#net2}
N 610 -80 610 90 {lab=out}
N 610 -170 610 -140 {lab=AVDD}
N 610 -110 630 -110 {lab=AVDD}
N 630 -170 630 -110 {lab=AVDD}
N 610 -170 630 -170 {lab=AVDD}
N 610 150 610 200 {lab=AVSS}
N 610 200 650 200 {lab=AVSS}
N 650 120 650 200 {lab=AVSS}
N 610 120 650 120 {lab=AVSS}
N 190 -170 410 -170 {lab=AVDD}
N 430 -170 610 -170 {lab=AVDD}
N -30 200 170 200 {lab=AVSS}
N 210 200 410 200 {lab=AVSS}
N 450 200 610 200 {lab=AVSS}
N 170 0 330 0 {lab=#net1}
N 410 0 530 0 {lab=#net2}
N 610 0 700 0 {lab=out}
N -290 -0 -90 0 {lab=in_out}
N -90 -0 90 -0 {lab=in_out}
C {sky130_fd_pr/pfet_01v8.sym} -510 30 0 0 {name=M2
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
C {sky130_fd_pr/nfet_01v8.sym} -510 130 0 0 {name=M1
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
C {iopin.sym} -630 -220 2 0 {name=p1 lab=DVDD}
C {ipin.sym} -629.6500909112482 -76.39759018976409 0 0 {name=p2 lab=in}
C {opin.sym} -670 -40 0 0 {name=p3 lab=out}
C {lab_wire.sym} -580 80 0 0 {name=p4 sig_type=std_logic lab=in}
C {lab_wire.sym} -470 -30 0 0 {name=p5 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} -480 180 2 0 {name=p6 sig_type=std_logic lab=DVSS}
C {lab_wire.sym} -440 80 0 0 {name=p7 sig_type=std_logic lab=inb}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -310 -100 0 0 {name=M3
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -50 -100 0 1 {name=M4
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -270 120 0 1 {name=M5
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -90 120 0 0 {name=M6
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 150 -110 0 0 {name=M7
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 150 120 0 0 {name=M8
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 390 -110 0 0 {name=M9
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 390 120 0 0 {name=M10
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 590 -110 0 0 {name=M11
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 590 120 0 0 {name=M12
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
C {lab_wire.sym} -380 -100 0 0 {name=p8 sig_type=std_logic lab=in}
C {lab_wire.sym} 0 -100 0 1 {name=p9 sig_type=std_logic lab=inb}
C {lab_wire.sym} -290 20 0 0 {name=p10 sig_type=std_logic lab=in_out}
C {lab_wire.sym} -70 -10 0 0 {name=p11 sig_type=std_logic lab=inb_out}
C {lab_wire.sym} 670 0 1 0 {name=p12 sig_type=std_logic lab=out}
C {lab_wire.sym} 100 -170 0 0 {name=p13 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} 80 200 2 0 {name=p14 sig_type=std_logic lab=AVSS}
C {iopin.sym} -630 -190 2 0 {name=p15 lab=DVSS}
C {iopin.sym} -630 -160 2 0 {name=p16 lab=AVDD}
C {iopin.sym} -630 -120 2 0 {name=p17 lab=AVSS}
