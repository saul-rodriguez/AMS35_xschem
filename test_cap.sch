v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 -210 40 -170 {lab=0}
N 40 -180 160 -180 {lab=0}
N 160 -200 160 -180 {lab=0}
N 40 -290 40 -270 {lab=VIN}
N 40 -290 70 -290 {lab=VIN}
N 130 -290 160 -290 {lab=VOUT}
N 160 -290 160 -260 {lab=VOUT}
N 30 -290 40 -290 {lab=VIN}
C {code_shown.sym} 240 -320 0 0 {name=s1 only_toplevel=false value="
.lib /home/saul/Dropbox/Work/projects/ngspice/AMS_NGSPICE/ngspice/cap.lib tm

.option temp=21
.option savecurrents 
.save all 

.control
op
write test_cap.raw

pz vin 0 vout 0 vol pz

show all
print all

.endc


"
}
C {gnd.sym} 40 -170 0 0 {name=l2 lab=0
}
C {vsource.sym} 40 -240 0 0 {name=V4 value="dc 1 ac 1" savecurrent=false}
C {lab_pin.sym} 30 -290 0 0 {name=p4 sig_type=std_logic lab=VIN
}
C {res.sym} 100 -290 3 0 {name=R1
value=1
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 160 -290 0 1 {name=p1 sig_type=std_logic lab=VOUT
}
C {cpoly.sym} 160 -230 0 0 {name=C1
w=10e-6
l=10e-6
m=2
area="expr(' @w * @l ')"
peri="expr(' 2 * @w + 2 * @l ')"
model=cpoly
spiceprefix=X}
