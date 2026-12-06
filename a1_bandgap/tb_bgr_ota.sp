* Assignment 4: the same bandgap core, now with your own amplifier instead of the ideal one
* Build first, dissect later. Write down your prediction BEFORE running this.
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.param R2val = 5.4k
* put your flattest R3 from Assignment 3 here:
.param R3val = 50k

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
.nodeset v(g)=0.6 v(x)=0.7 v(y)=0.7 v(vref)=1.2

* tighter accuracy: the default (reltol=1e-3) is about 1 mV on 1.1 V, as big as what we measure
.option reltol=1e-6

.control
* 1) one run at the R3 written above, with plots
dc temp -40 125 5
let vref_mv = v(vref) * 1000
let offset_uv = (v(y) - v(x)) * 1e6
meas dc vref_27 find vref_mv at=27
meas dc vref_max max vref_mv
meas dc vref_min min vref_mv
meas dc offset_27 find offset_uv at=27
meas dc tail_m40 find v(tail) at=-40
meas dc g_tmin min v(g)
meas dc g_tmax max v(g)
plot vref_mv xlabel 'temperature (C)' ylabel 'VREF (mV)'
plot offset_uv xlabel 'temperature (C)' ylabel 'V(Y) - V(X) (uV)'
* 2) against your spec (Assignment 3b): line regulation at 27 C
reset
dc VDD 1.7 1.9 0.01
let vr = v(vref) * 1000
meas dc vlo find vr at=1.7
meas dc vhi find vr at=1.9
meas dc g_lo find v(g) at=1.7
meas dc g_hi find v(g) at=1.9
echo "line regulation = (vhi - vlo)/0.2 mV/V ; tail headroom at -40 C = 1.8 - tail_m40 ; G range: g_tmin ... g_tmax (temperature), g_lo ... g_hi (VDD)"
* 3) re-tune R3 for the real amplifier: put YOUR list here (about five values around your Assignment 3 best)
foreach r 35k 40k 45k 50k 55k
  alterparam R3val = $r
  reset
  dc temp -40 125 5
  let vr = v(vref) * 1000
  meas dc vmax max vr
  meas dc vmin min vr
  meas dc v27 find vr at=27
  echo "R3 = $r   (look at vmax - vmin above)"
end
.endc
.end
