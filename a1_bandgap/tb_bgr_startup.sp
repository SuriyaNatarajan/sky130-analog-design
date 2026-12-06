* Assignment 5: does the bandgap start? Power it up held "off", let go, and watch.
* Build first, dissect later. Write down your prediction BEFORE running this.
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.param R2val = 5.4k
.param R3val = 42k

* the bandgap core: three matched PMOS current sources, gates driven by the amplifier (node G)
* power-up: VDD ramps from 0 to 1.8 V in 10 us
VDD vdd 0 PWL(0 0 10u 1.8)
* the worst starting state: a switch holds G at VDD (all PMOS off, no current anywhere) until 20 us, then lets go
SHOLD g vdd ctl 0 SWHOLD
.model SWHOLD sw vt=0.5 vh=0.1 ron=100 roff=1e12
VCTL ctl 0 PWL(0 1 20u 1 20.1u 0)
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
* a REAL tail, fed from the core like M1-M3 (stretch 2): put a '*' in front of ITAIL and remove it here
*XMT tail g vdd vdd sky130_fd_pr__pfet_01v8 L=2 W=40
XMA da y tail vdd sky130_fd_pr__pfet_01v8_lvt L=1 W=10
XMB g  x tail vdd sky130_fd_pr__pfet_01v8_lvt L=1 W=10
XMC da da 0 0 sky130_fd_pr__nfet_01v8 L=2 W=4
XMD g  da 0 0 sky130_fd_pr__nfet_01v8 L=2 W=4

* three startup circuits: remove the '*' from ONE block at a time (Assignment 5 compares them)
* --- (a) divider + NMOS from G to X: on while X is low, off once X is up ---
*RS1 vdd vb 900k
*RS2 vb 0 900k
*XMS g vb x 0 sky130_fd_pr__nfet_01v8 L=1 W=1
* --- (b) a weak inverter watches X; while X is low its output turns on an NMOS that pulls G down ---
*XPI inv x vdd vdd sky130_fd_pr__pfet_01v8 L=20 W=0.42
*XNI inv x 0 0 sky130_fd_pr__nfet_01v8 L=1 W=1
*XMS g inv 0 0 sky130_fd_pr__nfet_01v8 L=1 W=1
* --- (c) a tiny current always pushed into X, so "no current" cannot exist ---
*IINJ vdd x DC 50n

* tighter accuracy: the default (reltol=1e-3) is about 1 mV on 1.1 V, as big as what we measure
.option reltol=1e-6
* for (a) and (b): remove the '*' to record the startup transistor's current
*.save all @m.xms.msky130_fd_pr__nfet_01v8[id]

.control
tran 0.1u 120u
meas tran vref_end find v(vref) at=120u
meas tran g_end find v(g) at=120u
meas tran t_start when v(vref)=1.0 cross=1
let delay_us = t_start*1e6 - 20
echo "start delay after letting go (us) = $&delay_us"
let idd_ua = -i(vdd) * 1e6
meas tran idd_end find idd_ua at=120u
*meas tran ims_end find @m.xms.msky130_fd_pr__nfet_01v8[id] at=120u
plot v(vref) v(g) v(x) xlabel 'time (s)' ylabel 'V'
.endc
.end
