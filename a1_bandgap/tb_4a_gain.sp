* Assignment 4a, Section 3a: finite gain. One knob changes: the gain A.
* Write your predictions BEFORE running this.
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.param R2val = 5.4k
* your flattest R3 from Assignment 3:
.param R3val = 47.8k
* the amplifier knobs: gain (V/V), offset at 27 C (V), offset drift (V per C)
.param A    = 1e4
.param VOS  = 0
.param DVOS = 0

.include bgr_core.inc
.include amp_mine.inc
.include amp_ref.inc

* the amplifier: + input on Y, - input on X, output drives the gates G.
* Your model (amp_mine.inc) is on. Stuck? Move the * to the other line to use the recipe instead.
XAMP y x g amp     A={A} VOS={VOS} DVOS={DVOS}
*XAMP y x g amp_ref A={A} VOS={VOS} DVOS={DVOS}

.nodeset v(g)=0.6 v(x)=0.7 v(y)=0.7 v(vref)=1.2
* tighter accuracy: the default is about 1 mV on 1.2 V, as big as what we measure
.option reltol=1e-6

.control
foreach a 30 100 1000 1e4
  alterparam A = $a
  reset
  * Part 1: temperature sweep at VDD = 1.8 V
  dc temp -40 125 5
  let vr = v(vref) * 1000
  let d_uv = (v(y) - v(x)) * 1e6
  meas dc v27 find vr at=27
  meas dc vm40 find vr at=-40
  meas dc v125 find vr at=125
  meas dc vmax max vr
  meas dc vmin min vr
  meas dc d27 find d_uv at=27
  let spread = vmax - vmin
  let ends = v125 - vm40
  echo "GAIN A = $a : VREF(27) = $&v27 mV, spread = $&spread mV, VREF(125) - VREF(-40) = $&ends mV, VY - VX at 27 C = $&d27 uV"
  * Part 2: supply sweep at 27 C (same A: no reset needed)
  dc VDD 1.7 1.9 0.01
  let vr = v(vref) * 1000
  meas dc vlo find vr at=1.7
  meas dc vhi find vr at=1.9
  let linereg = (vhi - vlo) / 0.2
  echo "LINE A = $a : VREF(1.7 V) = $&vlo mV, VREF(1.9 V) = $&vhi mV, line regulation = $&linereg mV/V"
end
.endc
.end
