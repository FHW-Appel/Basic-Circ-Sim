v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 20 -770 820 -370 {flags=graph
y1=-0.074882263
y2=1.1047652
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=0.01
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
smz0=50
rawfile=$netlist_dir/cap_charging.raw
sim_type=tran
color=4
node=cap
hilight_wave=-1
autoload=1}
N 250 -330 250 -270 {lab=#net1}
N 250 -330 470 -330 {lab=#net1}
N 470 -270 470 -250 {lab=cap}
N 250 -190 470 -190 {lab=0}
N 250 -210 250 -190 {lab=0}
C {devices/vsource.sym} 250 -240 0 0 {name=V1
value="pulse(0 1 0 10u 10u 5m 10m)"
savecurrent=false}
C {devices/res.sym} 470 -300 0 0 {name=R1
value=1k
footprint=1206
device=resistor
m=1}
C {devices/capa.sym} 470 -220 0 0 {name=C1
m=1
value=1u
footprint=1206
device="ceramic capacitor"}
C {devices/gnd.sym} 250 -190 0 0 {name=l1 lab=0}
C {devices/lab_wire.sym} 470 -260 0 0 {name=p1 sig_type=std_logic lab=cap}
C {devices/simulator_commands_shown.sym} 0 -270 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false 
value="
* ngspice commands
.control
* 1. Transient
save all
tran 1u 10m
write cap_charging.raw

quit 0

.endc

"}
