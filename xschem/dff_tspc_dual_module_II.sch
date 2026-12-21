v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -380 -160 -320 -160 {lab=D}
N -380 -160 -380 80 {lab=D}
N -380 80 -320 80 {lab=D}
N -280 -30 -280 50 {lab=A}
N -280 -130 -280 -90 {lab=#net1}
N -280 -230 -280 -190 {lab=DVDD}
N 190 -230 190 -190 {lab=DVDD}
N -80 -230 -80 -190 {lab=#net2}
N -280 -160 -250 -160 {lab=DVDD}
N -250 -230 -250 -160 {lab=DVDD}
N -280 -60 -250 -60 {lab=DVDD}
N -250 -160 -250 -60 {lab=DVDD}
N -360 -60 -320 -60 {lab=CLK}
N -280 110 -280 150 {lab=DVSS}
N -280 150 -250 150 {lab=DVSS}
N -250 80 -250 150 {lab=DVSS}
N -280 80 -250 80 {lab=DVSS}
N -80 110 -80 150 {lab=DVSS}
N -250 150 -80 150 {lab=DVSS}
N -80 80 -50 80 {lab=DVSS}
N -50 80 -50 150 {lab=DVSS}
N -80 150 -50 150 {lab=DVSS}
N -80 -30 -80 50 {lab=#net3}
N -80 -130 -80 -90 {lab=B}
N -160 -60 -120 -60 {lab=A}
N -160 -60 -160 10 {lab=A}
N -280 10 -160 10 {lab=A}
N -80 -160 -40 -160 {lab=DVDD}
N -40 -230 -40 -160 {lab=DVDD}
N 190 -130 190 -90 {lab=Q_bar}
N 190 -160 220 -160 {lab=DVDD}
N 220 -230 220 -160 {lab=DVDD}
N 190 -230 220 -230 {lab=DVDD}
N 190 -60 220 -60 {lab=DVSS}
N 60 -160 100 -160 {lab=B}
N 60 -160 60 80 {lab=B}
N 60 80 100 80 {lab=B}
N 190 -30 190 50 {lab=#net4}
N 190 110 190 150 {lab=DVSS}
N -50 150 140 150 {lab=DVSS}
N -80 -110 60 -110 {lab=B}
N 190 80 220 80 {lab=DVSS}
N 220 80 220 150 {lab=DVSS}
N 190 150 220 150 {lab=DVSS}
N 220 -60 220 80 {lab=DVSS}
N -80 -60 -50 -60 {lab=DVSS}
N -50 -60 -50 80 {lab=DVSS}
N -180 80 -120 80 {lab=CLK}
N -180 -160 -120 -160 {lab=CLK}
N 100 -160 150 -160 {lab=B}
N 100 80 150 80 {lab=B}
N 90 -60 150 -60 {lab=CLK}
N 140 150 190 150 {lab=DVSS}
N 190 -110 280 -110 {lab=Q_bar}
N -460 -40 -380 -40 {lab=D}
N 360 -110 400 -110 {lab=Q}
N -180 -260 -120 -260 {lab=B_in}
N -280 -360 -280 -230 {lab=DVDD}
N -280 -360 -80 -360 {lab=DVDD}
N -80 -360 -80 -290 {lab=DVDD}
N -80 -260 -40 -260 {lab=DVDD}
N -40 -360 -40 -260 {lab=DVDD}
N -80 -360 -40 -360 {lab=DVDD}
N -40 -260 -40 -230 {lab=DVDD}
N -280 -230 -250 -230 {lab=DVDD}
N 190 -360 190 -230 {lab=DVDD}
N -40 -360 190 -360 {lab=DVDD}
N -200 220 280 220 {lab=A}
N -200 10 -200 220 {lab=A}
N 360 220 420 220 {lab=MC_out}
C {sky130_fd_pr/pfet_01v8.sym} -300 -160 0 0 {name=M1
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
C {sky130_fd_pr/pfet_01v8.sym} -300 -60 0 0 {name=M2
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
C {sky130_fd_pr/pfet_01v8.sym} -100 -160 0 0 {name=M3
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
C {sky130_fd_pr/pfet_01v8.sym} 170 -160 0 0 {name=M4
W=0.55
L=0.30
nf=1
mult=14
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -300 80 0 0 {name=M5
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
C {sky130_fd_pr/nfet_01v8.sym} -100 80 0 0 {name=M6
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
C {sky130_fd_pr/nfet_01v8.sym} -100 -60 0 0 {name=M7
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
C {sky130_fd_pr/nfet_01v8.sym} 170 -60 0 0 {name=M8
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
C {sky130_fd_pr/nfet_01v8.sym} 170 80 0 0 {name=M9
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
C {sky130_stdcells/inv_4.sym} 320 -110 0 0 {name=x1 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {iopin.sym} -660 -290 0 0 {name=p1 lab=DVDD}
C {ipin.sym} -610 -230 0 0 {name=p2 lab=D}
C {lab_wire.sym} -150 -160 0 0 {name=p3 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -150 80 0 0 {name=p4 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -340 -60 0 0 {name=p5 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 120 -60 0 0 {name=p6 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -430 -40 0 0 {name=p7 sig_type=std_logic lab=D}
C {lab_wire.sym} -180 10 0 0 {name=p8 sig_type=std_logic lab=A}
C {lab_wire.sym} 30 -110 0 0 {name=p9 sig_type=std_logic lab=B}
C {lab_wire.sym} 260 -110 0 0 {name=p10 sig_type=std_logic lab=Q_bar}
C {lab_wire.sym} 380 -110 0 1 {name=p11 sig_type=std_logic lab=Q}
C {lab_wire.sym} 40 -360 0 0 {name=p12 sig_type=std_logic lab=DVDD}
C {lab_wire.sym} 50 150 0 0 {name=p13 sig_type=std_logic lab=DVSS}
C {iopin.sym} -660 -260 0 0 {name=p14 lab=DVSS}
C {ipin.sym} -610 -200 0 0 {name=p15 lab=CLK}
C {opin.sym} -630 -120 0 0 {name=p16 lab=Q}
C {opin.sym} -630 -80 0 0 {name=p17 lab=MC_out}
C {sky130_fd_pr/pfet_01v8.sym} -100 -260 0 0 {name=M10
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
C {ipin.sym} -610 -170 0 0 {name=p18 lab=B_in}
C {lab_wire.sym} -150 -260 0 0 {name=p19 sig_type=std_logic lab=B_in}
C {sky130_stdcells/inv_2.sym} 320 220 0 0 {name=x2 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {lab_wire.sym} 390 220 0 1 {name=p20 sig_type=std_logic lab=MC_out}
