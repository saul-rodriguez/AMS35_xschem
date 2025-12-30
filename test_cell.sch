v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 60 20 90 20 {lab=G}
N 60 -60 60 20 {lab=G}
N 60 -60 90 -60 {lab=G}
N 130 -30 130 -10 {lab=#net1}
N 130 20 140 20 {lab=S}
N 140 20 140 70 {lab=S}
N 130 70 140 70 {lab=S}
N 130 50 130 70 {lab=S}
N 140 -60 140 20 {lab=S}
N 130 -60 140 -60 {lab=S}
N 130 -110 130 -90 {lab=D}
C {nmos_4.sym} 110 20 0 0 {name=m1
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
C {iopin.sym} 60 -20 0 1 {name=p1 lab=G}
C {iopin.sym} 130 -110 0 1 {name=p2 lab=D}
C {iopin.sym} 130 70 0 1 {name=p3 lab=S}
C {nmos_4.sym} 110 -60 0 0 {name=m2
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
