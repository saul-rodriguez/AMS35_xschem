v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 -290 40 -270 {lab=DP}
N 40 -210 40 -170 {lab=0}
N 40 -180 160 -180 {lab=0}
N 160 -200 160 -180 {lab=0}
N 160 -290 160 -260 {lab=DP}
N 40 -290 160 -290 {lab=DP}
C {code_shown.sym} 240 -320 0 0 {name=s1 only_toplevel=false value="
.lib /home/saul/Dropbox/Work/projects/ngspice/AMS_NGSPICE/ngspice/res.lib tm

.option temp=21
.option savecurrents 
.save all 

.control
op
write test_res.raw
.endc


"
}
C {gnd.sym} 40 -170 0 0 {name=l2 lab=0
}
C {vsource.sym} 40 -240 0 0 {name=V4 value=1.0 savecurrent=false}
C {lab_pin.sym} 40 -290 0 0 {name=p4 sig_type=std_logic lab=DP
}
C {rpolyh.sym} 160 -230 0 0 {name=R1
w=1e-6
l=1e-6
model=rpolyh
spiceprefix=X
}
