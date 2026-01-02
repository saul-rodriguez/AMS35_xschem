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
N 95 -165 95 -145 {lab=0}
N 95 -195 105 -195 {lab=0}
N 105 -195 105 -155 {lab=0}
N 95 -155 105 -155 {lab=0}
N 20 -195 20 -75 {lab=G}
N 20 -195 55 -195 {lab=G}
N 95 -225 175 -225 {lab=D}
N 175 -225 175 -80 {lab=D}
N 120 -440 120 -430 {lab=DP}
N 120 -490 200 -490 {lab=DP}
N 120 -460 120 -440 {lab=DP}
N 120 -490 120 -460 {lab=DP}
N 40 -490 40 -480 {lab=DP}
N 40 -490 120 -490 {lab=DP}
N 40 -420 40 -400 {lab=GP}
N 40 -400 80 -400 {lab=GP}
N 200 -490 200 -470 {lab=DP}
N 120 -370 200 -370 {lab=0}
N 200 -410 200 -370 {lab=0}
N 120 -400 130 -400 {lab=DP}
N 130 -490 130 -400 {lab=DP}
N 120 -580 130 -580 {lab=DP}
N 130 -620 130 -580 {lab=DP}
N 120 -620 130 -620 {lab=DP}
N 120 -620 120 -610 {lab=DP}
N 130 -620 180 -620 {lab=DP}
N 180 -620 180 -490 {lab=DP}
N 70 -580 70 -400 {lab=GP}
N 70 -580 80 -580 {lab=GP}
N 120 -550 120 -530 {lab=0}
C {vsource.sym} 10 -30 0 0 {name=V1 value=0.5 savecurrent=false}
C {gnd.sym} 10 30 0 0 {name=l1 lab=0
}
C {vsource.sym} 190 -40 0 0 {name=V2 value=0.6 savecurrent=false}
C {lab_pin.sym} 10 -75 0 0 {name=p1 sig_type=std_logic lab=G}
C {lab_pin.sym} 190 -80 0 1 {name=p2 sig_type=std_logic lab=D}
C {code_shown.sym} 340 -510 0 0 {name=s1 only_toplevel=false value="
*.include /home/saul/Dropbox/Work/projects/ngspice/AMS_NGSPICE/hspiceS/c35/cmos49/tm/modn.mod
.include /home/saul/Dropbox/Work/projects/ngspice/AMS_NGSPICE/ngspice/ams_cmos.inc
.option temp=21
.option savecurrents 
.save all @m.xm1.m_nmos_ams[id] @m.xm1.m_nmos_ams[gm]
+ @m.xm2.m_nmos_ams[id] @m.xm2.m_nmos_ams[gm]
+ @m.xm3.m_pmos_ams[id] @m.xm3.m_pmos_ams[gm]
+ @m.xm4.m_pmos_ams[id] @m.xm4.m_pmos_ams[gm]

.control
op
write test_mos_ams.raw
.endc


"
}
C {nmos_ams.sym} 85 -35 0 0 {name=m1
W=1e-6
L=0.35e-6
nf=1
m=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.5e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.5e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.5e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.5e-6)')"
nrd="expr('0.29e-6 / @W ')" nrs="expr('0.5e-6 / @W ')"
model=nmos_ams
spiceprefix=x
}
C {nmos_ams.sym} 75 -195 0 0 {name=m2
W=1e-6
L=0.35e-6
nf=1
m=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.5e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.5e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.5e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.5e-6)')"
nrd="expr('0.29e-6 / @W ')" nrs="expr('0.5e-6 / @W ')"
model=nmos_ams
spiceprefix=x
}
C {gnd.sym} 95 -145 0 0 {name=l2 lab=0
}
C {vsource.sym} 40 -450 0 0 {name=V3 value=0.7 savecurrent=false}
C {gnd.sym} 200 -370 0 0 {name=l3 lab=0
}
C {vsource.sym} 200 -440 0 0 {name=V4 value=0.7 savecurrent=false}
C {lab_pin.sym} 40 -400 0 0 {name=p3 sig_type=std_logic lab=GP}
C {lab_pin.sym} 200 -490 0 1 {name=p4 sig_type=std_logic lab=DP
}
C {pmos_ams.sym} 100 -400 0 0 {name=m3
W=1e-6
L=0.35e-6
nf=1
m=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.5e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.5e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.5e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.5e-6)')"
nrd="expr('0.29e-6 / @W ')" nrs="expr('0.5e-6 / @W ')"
model=pmos_ams
spiceprefix=x
}
C {pmos_ams.sym} 100 -580 0 0 {name=m4
W=1e-6
L=0.35e-6
nf=1
m=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.5e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.5e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.5e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.5e-6)')"
nrd="expr('0.29e-6 / @W ')" nrs="expr('0.5e-6 / @W ')"
model=pmos_ams
spiceprefix=x
}
C {gnd.sym} 120 -530 0 0 {name=l4 lab=0
}
