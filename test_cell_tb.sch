v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -60 -210 -60 -180 {lab=0}
N 150 -370 150 -340 {lab=#net1}
N 150 -370 330 -370 {lab=#net1}
N 150 -240 150 -210 {lab=0}
N -60 -290 -10 -290 {lab=#net2}
N -60 -290 -60 -270 {lab=#net2}
N -60 -180 150 -180 {lab=0}
N 150 -210 150 -180 {lab=0}
N 330 -370 330 -290 {lab=#net1}
N 150 -180 330 -180 {lab=0}
N 330 -230 330 -180 {lab=0}
N 110 -180 110 -160 {lab=0}
C {vsource.sym} -60 -240 0 0 {name=V1 value=1 savecurrent=false}
C {gnd.sym} 110 -160 0 0 {name=l1 lab=0
}
C {vsource.sym} 330 -260 0 0 {name=V2 value=3.3 savecurrent=false
}
C {code_shown.sym} 410 -350 0 0 {name=s1 only_toplevel=false value="
.include /home/saul/Dropbox/Work/projects/ngspice/AMS_NGSPICE/hspiceS/c35/cmos49/tm/modn.mod
.include /home/saul/Dropbox/Work/projects/ngspice/AMS_NGSPICE/hspiceS/c35/cmos49/tm/modp.mod


.option temp=21
.option savecurrents
.save all @m.x1.m1[gm] @m.x1.m1[id] @m.x2.m1[gm] @m.x2.m1[id]

.control
op
write test_cell_tb.raw
.endc


"
}
C {test_cell.sym} 140 -290 0 0 {name=x1}
