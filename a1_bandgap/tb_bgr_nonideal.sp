* Assignment 3b: the bandgap core with an amplifier that is NOT ideal (one imperfection at a time)
* Build first, dissect later. Write your bets BEFORE running this.
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.param R2val = 5.4k
* put YOUR best R3 from Assignment 3 here:
.param R3val = 48k

* the amplifier's knobs (part 1 of Assignment 3b changes them one at a time):
.param A    = 1e4
* gain (V/V)
.param VOS  = 0
* input offset at 27 C (V)
.param DVOS = 0
* offset drift (V per C)
.param SW   = 1
* +1 = normal inputs, -1 = inputs swapped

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

* a behavioural amplifier: gain A, offset VOS (+ drift DVOS), output limited to 0 ... 1.8 V like a real one
* its output rests at 0.9 V when its input is zero; tanh keeps it between the rails
BAMP g 0 V = {0.9 + 0.9*tanh(A*(SW*(v(y) - v(x)) + VOS + DVOS*(temper - 27))/0.9)}
.nodeset v(g)=0.6 v(x)=0.7 v(y)=0.7 v(vref)=1.2

* tighter accuracy: the default (reltol=1e-3) is about 1 mV on 1.1 V, as big as what we measure
.option reltol=1e-6

.control
* each experiment: one knob changed, temperature swept, VREF measured
* 0) baseline: where X (= the amplifier's inputs) and G (= its output) sit over temperature
dc temp -40 125 5
meas dc x_m40 find v(x) at=-40
meas dc x_125 find v(x) at=125
meas dc g_m40 find v(g) at=-40
meas dc g_125 find v(g) at=125
echo "BASELINE (A = 1e4, no offset)"
* 1) gain: A = 30, 100, 1000, 10000 (temperature sweep, then a VDD sweep at 27 C)
foreach a 30 100 1000 1e4
  alterparam A = $a
  reset
  dc temp -40 125 5
  let vr = v(vref) * 1000
  meas dc v27 find vr at=27
  meas dc vmax max vr
  meas dc vmin min vr
  let dxy_uv = (v(y) - v(x)) * 1e6
  meas dc dxy27 find dxy_uv at=27
  reset
  dc VDD 1.7 1.9 0.01
  let vr = v(vref) * 1000
  meas dc vlo find vr at=1.7
  meas dc vhi find vr at=1.9
  meas dc glo find v(g) at=1.7
  meas dc ghi find v(g) at=1.9
  echo "GAIN A = $a  (line regulation = (vhi - vlo)/0.2 mV/V)"
end
alterparam A = 1e4
* 2) inputs swapped (Y on the - input, X on the +)
alterparam SW = -1
reset
op
echo "SWAPPED: VREF = $&v(vref)  G = $&v(g)  X = $&v(x)  Y = $&v(y)"
alterparam SW = 1
* 3) offset: VOS = -5, -2, 0, +2, +5 mV
foreach v -5m -2m 0 2m 5m
  alterparam VOS = $v
  reset
  dc temp -40 125 5
  let vr = v(vref) * 1000
  meas dc v27 find vr at=27
  meas dc vmax max vr
  meas dc vmin min vr
  echo "OFFSET VOS = $v"
end
alterparam VOS = 0
* 4) an offset that drifts: 0 at 27 C, +20 uV/C
alterparam DVOS = 20u
reset
dc temp -40 125 5
let vr = v(vref) * 1000
meas dc v27 find vr at=27
meas dc vmax max vr
meas dc vmin min vr
echo "DRIFT 20 uV/C"
alterparam DVOS = 0
.endc
.end
