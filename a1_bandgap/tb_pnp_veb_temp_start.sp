* Assignment 1: VEB of a diode-connected sky130 PNP vs temperature
* The circuit is ready. The .control block is yours to write (see the checklist inside it).
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt

* the PNP subcircuit pins are: Collector Base Emitter
* collector and base both at ground -> the transistor behaves like a diode (emitter-base junction)
.param IBIAS = 10u

XQ1 0 0 E sky130_fd_pr__pnp_05v5_W3p40L3p40

* 10 uA pushed into the emitter (SPICE: current flows from the 1st node, through the source, to the 2nd node)
I_BIAS 0 E DC {IBIAS}

.control
* YOUR .control block must:
*   1. sweep the temperature from -40 to 125 C in 5 C steps
*   2. call v(E) "veb", and make its slope in mV/C
*   3. print veb and its slope at -40, 27 and 125 C
*   4. plot both against temperature
* commands you need: dc temp, let, deriv, meas, plot  (all in BGR_reference.pdf)

.endc
.end
