* Assignment 3: bandgap core with an ideal amplifier
* Write down your prediction BEFORE running this.
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.param R2val = 5.4k
.param R3val = 40k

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

* ideal amplifier: G = 10000 x (V(Y) - V(X)), which forces V(X) = V(Y)
EAMP g 0 y x 1e4
.nodeset v(g)=0.6 v(x)=0.7 v(y)=0.7 v(vref)=1.2

* tighter accuracy: the default (reltol=1e-3) is about 1 mV on 1.1 V, as big as what we measure
.option reltol=1e-6

.control
* 1) one run at the R3 written above, with plots
dc temp -40 125 5
let vref_mv = v(vref) * 1000
meas dc vref_27 find vref_mv at=27
meas dc vref_max max vref_mv
meas dc vref_min min vref_mv
let i_r1_ua = (v(y) - v(e2)) / 5.4e3 * 1e6
meas dc i_27 find i_r1_ua at=27
plot vref_mv xlabel 'temperature (C)' ylabel 'VREF (mV)'
plot v(x) v(e2) xlabel 'temperature (C)' ylabel 'V (V)'
* 2) the same sweep for several R3 values: find the flattest
foreach r 30k 40k 50k 60k 70k
  alterparam R3val = $r
  reset
  dc temp -40 125 5
  let vr = v(vref) * 1000
  meas dc vmax max vr
  meas dc vmin min vr
  meas dc v27 find vr at=27
  * YOUR lines here: for this R3, print
  *   the spread  max - min  (mV), and
  *   the TC in ppm/C = (max - min) / (VREF at 27 C x 165 C) x 1e6
  echo "R3 = $r"
end
.endc
.end
