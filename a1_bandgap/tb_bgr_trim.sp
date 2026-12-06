* Assignment 3b, part 2: trim a mystery amplifier
* One run = one pass. The file first prints YOUR CHIP NOW (the R3val and VTRIM set below),
* then tries the ONE list in the loop at the bottom. Write down what you expect before each run.
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.include amp_mystery.inc

.param ROUND = 1
* which mystery amplifier: 1, 2 or 3
.param R2val = 5.4k
.param R3val = 48k
* trim knob 1: start from YOUR best R3 from Assignment 3
.param VTRIM = 0
* trim knob 2: a small voltage added at the amplifier's input (V), like a trim DAC on a real chip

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

* the mystery amplifier: Y on its + input, X on its - input, your trim added at its input
XAMP g y x amp_mystery round={ROUND} trim={VTRIM}
.nodeset v(g)=0.55 v(x)=0.85 v(y)=0.85 v(vref)=1.22
.option reltol=1e-6

.control
* ---- YOUR CHIP NOW: the values set above ----
dc temp -40 125 5
let vr = v(vref) * 1000
meas dc v27 find vr at=27
meas dc vmax max vr
meas dc vmin min vr
let spread = vmax - vmin
echo "YOUR CHIP NOW:  VREF(27 C) = $&v27 mV   max - min = $&spread mV"
reset
dc VDD 1.7 1.9 0.01
let vr = v(vref) * 1000
meas dc vlo find vr at=1.7
meas dc vhi find vr at=1.9
let linereg = (vhi - vlo) / 0.2
echo "               line regulation = $&linereg mV/V"

* ---- ONE PASS: try a list for ONE knob (keep the other loop commented) ----
foreach k 46k 48k 50k
  alterparam R3val = $k
*foreach k -2m 0 2m
*  alterparam VTRIM = $k
  reset
  dc temp -40 125 5
  let vr = v(vref) * 1000
  meas dc v27 find vr at=27
  meas dc vmax max vr
  meas dc vmin min vr
  let spread = vmax - vmin
  echo "TRY $k  ->  VREF(27 C) = $&v27 mV   max - min = $&spread mV"
end
.endc
.end
