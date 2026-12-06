* Assignment 6: the final bandgap (your amplifier + startup) across temperature; the corner comes from run_corners.sh
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.param R2val = 5.4k
* your R3, re-tuned for the real amplifier in Assignment 4:
.param R3val = 42k

* the bandgap core: three matched PMOS current sources, gates driven by the amplifier (node G)
VDD vdd 0 1.8
XM1 x    g vdd vdd sky130_fd_pr__pfet_01v8 L=2 W=20
XM2 y    g vdd vdd sky130_fd_pr__pfet_01v8 L=2 W=20
XM3 vref g vdd vdd sky130_fd_pr__pfet_01v8 L=2 W=20

* branch 1: Q1 alone (diode-connected substrate PNP: collector and base at ground)
XQ1 0 0 x sky130_fd_pr__pnp_05v5_W3p40L3p40

* branch 2: R2 in series with Q2 (eight PNPs in parallel)
R2 y e2 {R2val}
XQ2a 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2b 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2c 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2d 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2e 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2f 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2g 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2h 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40

* branch 3 (output): R3 in series with Q3; VREF is the top of R3
R3 vref e3 {R3val}
XQ3 0 0 e3 sky130_fd_pr__pnp_05v5_W3p40L3p40

* your amplifier: PMOS input pair (low-Vt), NMOS current-mirror load, ideal 20 uA tail current
* + input = Y (gate of XMA), - input = X (gate of XMB), output = G
ITAIL vdd tail DC 20u
XMA da y tail vdd sky130_fd_pr__pfet_01v8_lvt L=1 W=10
XMB g  x tail vdd sky130_fd_pr__pfet_01v8_lvt L=1 W=10
XMC da da 0 0 sky130_fd_pr__nfet_01v8 L=2 W=4
XMD g  da 0 0 sky130_fd_pr__nfet_01v8 L=2 W=4

* startup: when X is near 0 V, XMS pulls G down and current starts; once X reaches ~0.74 V it turns itself off
RS1 vdd vb 900k
RS2 vb 0 900k
XMS g vb x 0 sky130_fd_pr__nfet_01v8 L=1 W=1
.nodeset v(g)=0.6 v(x)=0.7 v(y)=0.7 v(vref)=1.2

* tighter accuracy: the default (reltol=1e-3) is about 1 mV on 1.1 V, as big as what we measure
.option reltol=1e-6

.control
dc temp -40 125 5
let vref_mv = v(vref) * 1000
meas dc vref_27 find vref_mv at=27
meas dc vref_max max vref_mv
meas dc vref_min min vref_mv
wrdata vref_vs_temp.txt vref_mv
.endc
.end
