v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 10 0 10 30 {lab=0}
N 10 20 190 20 {lab=0}
N 190 -10 190 20 {lab=0}
N 105 -5 105 20 {lab=0}
N 105 -35 115 -35 {lab=0}
N 115 -35 115 20 {lab=0}
N 65 -75 65 -35 {lab=G}
N 10 -75 65 -75 {lab=G}
N 105 -80 105 -65 {lab=D}
N 105 -80 190 -80 {lab=D}
N 10 -75 10 -60 {lab=G}
N 190 -80 190 -70 {lab=D}
N 110 -250 110 -240 {lab=DP}
N 110 -300 190 -300 {lab=DP}
N 110 -270 110 -250 {lab=DP}
N 110 -300 110 -270 {lab=DP}
N 30 -300 30 -290 {lab=DP}
N 30 -300 110 -300 {lab=DP}
N 30 -230 30 -210 {lab=GP}
N 30 -210 70 -210 {lab=GP}
N 190 -300 190 -280 {lab=DP}
N 110 -180 190 -180 {lab=0}
N 190 -220 190 -180 {lab=0}
N 110 -210 120 -210 {lab=DP}
N 120 -300 120 -210 {lab=DP}
C {vsource.sym} 10 -30 0 0 {name=V1 value=0.3 savecurrent=false}
C {gnd.sym} 10 30 0 0 {name=l1 lab=0
}
C {vsource.sym} 190 -40 0 0 {name=V2 value=0.6 savecurrent=false}
C {lab_pin.sym} 10 -75 0 0 {name=p1 sig_type=std_logic lab=G}
C {lab_pin.sym} 190 -80 0 1 {name=p2 sig_type=std_logic lab=D}
C {code_shown.sym} 290 -220 0 0 {name=s1 only_toplevel=false value="
.include /home/saul/Dropbox/Work/projects/ngspice/AMS_NGSPICE/hspiceS/c35/cmos49/tm/modn.mod
.include /home/saul/Dropbox/Work/projects/ngspice/AMS_NGSPICE/hspiceS/c35/cmos49/tm/modp.mod


.option temp=21
.option savecurrents 
.save all @m1[gm] @m1[id] @m2[gm] @m2[id]

.control
op
write test_mos.raw
.endc


"
}
C {nmos_4.sym} 85 -35 0 0 {name=m1
W=1e-6
L=0.35e-6
nf=1
m=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.5e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.5e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.5e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.5e-6)')"
nrd="expr('0.29e-6 / @W ')" nrs="expr('0.5e-6 / @W ')"
model=modn
spiceprefix=x
}
C {vsource.sym} 30 -260 0 0 {name=V3 value=0.7 savecurrent=false}
C {gnd.sym} 190 -180 0 0 {name=l2 lab=0
}
C {vsource.sym} 190 -250 0 0 {name=V4 value=0.7 savecurrent=false}
C {lab_pin.sym} 30 -210 0 0 {name=p3 sig_type=std_logic lab=GP}
C {lab_pin.sym} 190 -300 0 1 {name=p4 sig_type=std_logic lab=DP
}
C {pmos_4.sym} 90 -210 0 0 {name=m2
W=1e-6
L=0.35e-6
nf=1
m=10
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.5e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.5e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.5e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.5e-6)')"
nrd="expr('0.29e-6 / @W ')" nrs="expr('0.5e-6 / @W ')"
model=modp
spiceprefix=x
}
