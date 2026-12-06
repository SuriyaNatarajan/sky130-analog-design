* Assignment 1: VEB of a diode-connected sky130 PNP vs temperature
* Build first, dissect later. Lock your bet in the Missions app BEFORE running this.
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice ss

* the PNP subcircuit pins are: Collector Base Emitter
* collector and base both at ground -> the transistor behaves like a diode (emitter-base junction)
.param IBIAS = 100u


XQ1 0 0 E sky130_fd_pr__pnp_05v5_W3p40L3p40

* 10 uA pushed into the emitter (SPICE: current flows from the 1st node, through the source, to the 2nd node)
I_BIAS 0 E DC {IBIAS}

.control
dc temp -40 125 5
let veb = v(e)
let slope_mv = deriv(veb) * 1000
* -40C
meas dc veb_m40 find veb at=-40
meas dc slope_m40 find slope_mv at=-40
* 27C
meas dc veb_27 find veb at=27
meas dc slope_27 find slope_mv at=27
* 125C
meas dc veb_125 find veb at=125
meas dc slope_125 find slope_mv at=125
plot veb xlabel 'temperature (C)' ylabel 'VEB (V)'
plot slope_mv xlabel 'temperature (C)' ylabel 'dVEB/dT (mV/C)'
.endc
.end
