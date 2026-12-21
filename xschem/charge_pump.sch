v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -240 -380 -240 -330 {lab=AVDD}
N -240 -380 260 -380 {lab=AVDD}
N 260 -380 260 -330 {lab=AVDD}
N -280 -300 -240 -300 {lab=AVDD}
N -280 -380 -280 -300 {lab=AVDD}
N -280 -380 -240 -380 {lab=AVDD}
N -200 -300 -120 -300 {lab=AVSS}
N 140 -300 220 -300 {lab=UP_bar}
N -240 -270 -240 -160 {lab=#net1}
N 260 -270 260 -160 {lab=#net2}
N -200 -130 220 -130 {lab=fb_signal}
N -280 -130 -240 -130 {lab=AVDD}
N -280 -300 -280 -130 {lab=AVDD}
N 260 -300 290 -300 {lab=AVDD}
N 290 -380 290 -300 {lab=AVDD}
N 260 -380 290 -380 {lab=AVDD}
N 260 -130 290 -130 {lab=AVDD}
N 290 -300 290 -130 {lab=AVDD}
N -240 -100 -240 260 {lab=output_mirror}
N 260 -100 260 260 {lab=output}
N -20 290 220 290 {lab=IDC}
N -20 290 -20 350 {lab=IDC}
N -350 350 -20 350 {lab=IDC}
N -350 290 -350 350 {lab=IDC}
N -350 290 -280 290 {lab=IDC}
N -240 320 -240 440 {lab=#net3}
N -240 290 -200 290 {lab=AVSS}
N -200 290 -200 470 {lab=AVSS}
N -240 470 -200 470 {lab=AVSS}
N 260 290 290 290 {lab=AVSS}
N 290 290 290 470 {lab=AVSS}
N 260 470 290 470 {lab=AVSS}
N 260 320 260 440 {lab=#net4}
N -240 500 -240 540 {lab=AVSS}
N -240 540 -200 540 {lab=AVSS}
N -200 470 -200 540 {lab=AVSS}
N 260 500 260 540 {lab=AVSS}
N 260 540 290 540 {lab=AVSS}
N 290 470 290 540 {lab=AVSS}
N 140 470 220 470 {lab=DN}
N -340 470 -280 470 {lab=AVDD}
N -560 470 -500 470 {lab=AVDD}
N -600 500 -600 540 {lab=AVSS}
N -630 540 -600 540 {lab=AVSS}
N -630 470 -630 540 {lab=AVSS}
N -630 470 -600 470 {lab=AVSS}
N -600 320 -600 440 {lab=#net5}
N -560 290 -350 290 {lab=IDC}
N -600 160 -600 260 {lab=IDC}
N -520 230 -520 290 {lab=IDC}
N -600 230 -520 230 {lab=IDC}
N -630 290 -600 290 {lab=AVSS}
N -630 290 -630 470 {lab=AVSS}
N 30 140 30 180 {lab=output}
N 30 180 260 180 {lab=output}
N -30 140 -30 180 {lab=output_mirror}
N -240 180 -30 180 {lab=output_mirror}
N -140 60 -70 60 {lab=AVDD}
N -140 100 -70 100 {lab=IDC}
N 60 60 140 60 {lab=AVSS}
N 0 -130 -0 -20 {lab=fb_signal}
C {xschem/two_stage_op_amp.sym} 0 60 3 0 {name=x1}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -220 -300 0 1 {name=M1
W=0.42
L=0.5
nf=1
mult=16
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 240 -300 0 0 {name=M2
W=0.42
L=0.5
nf=1
mult=16
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 240 -130 0 0 {name=M3
W=0.42
L=1
nf=1
mult=60
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -220 -130 0 1 {name=M4
W=0.42
L=1
nf=1
mult=60
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -260 290 0 0 {name=M5
W=0.75
L=1
nf=1
mult=50
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 240 290 0 0 {name=M6
W=0.75
L=1
nf=1
mult=50
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 240 470 0 0 {name=M7
W=0.75
L=0.5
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -260 470 0 0 {name=M8
W=0.75
L=0.5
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -580 290 0 1 {name=M9
W=0.75
L=1
nf=1
mult=20
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -580 470 0 1 {name=M10
W=0.75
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
C {lab_wire.sym} -600 180 0 0 {name=p1 sig_type=std_logic lab=IDC}
C {lab_wire.sym} -610 540 2 1 {name=p2 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -220 540 2 1 {name=p3 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} 280 540 2 1 {name=p4 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} 110 60 0 1 {name=p5 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -110 60 0 0 {name=p6 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -110 100 0 0 {name=p7 sig_type=std_logic lab=IDC}
C {lab_wire.sym} 260 30 0 1 {name=p8 sig_type=std_logic lab=output}
C {lab_wire.sym} -240 10 1 1 {name=p9 sig_type=std_logic lab=output_mirror}
C {lab_wire.sym} 180 470 0 0 {name=p10 sig_type=std_logic lab=DN
W=0.75
mult=16}
C {lab_wire.sym} 170 -300 0 0 {name=p11 sig_type=std_logic lab=UP_bar}
C {lab_wire.sym} 10 -380 0 0 {name=p12 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -170 -300 0 1 {name=p13 sig_type=std_logic lab=AVSS}
C {lab_wire.sym} -310 470 0 0 {name=p14 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -540 470 0 1 {name=p15 sig_type=std_logic lab=AVDD}
C {lab_wire.sym} -10 -130 0 1 {name=p16 sig_type=std_logic lab=fb_signal}
C {opin.sym} -685 -35 0 0 {name=p17 lab=output}
C {iopin.sym} -690 -230 0 0 {name=p18 lab=AVDD}
C {ipin.sym} -665 -75 0 0 {name=p19 lab=UP_bar}
C {ipin.sym} -665 -110 0 0 {name=p20 lab=DN}
C {iopin.sym} -690 -195 0 0 {name=p21 lab=AVSS}
C {ipin.sym} -665 -145 0 0 {name=p22 lab=IDC}
