* Assignment 2: dVEB of two sky130 PNPs at different current densities
* The circuit is ready. The .control block is yours to write (see the checklist inside it).
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.param IBIAS = 10u

* Q1: one PNP, diode-connected (pins: Collector Base Emitter), 10 uA into its emitter
XQ1 0 0 E1 sky130_fd_pr__pnp_05v5_W3p40L3p40
I1 0 E1 DC {IBIAS}

* Q2: eight identical PNPs in parallel (all pins shared) = 8x the emitter area, the same 10 uA in total
XQ2a 0 0 E2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2b 0 0 E2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2c 0 0 E2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2d 0 0 E2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2e 0 0 E2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2f 0 0 E2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2g 0 0 E2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2h 0 0 E2 sky130_fd_pr__pnp_05v5_W3p40L3p40
I2 0 E2 DC {IBIAS}

.control
* YOUR .control block must:
*   1. sweep the temperature from -40 to 125 C in 5 C steps
*   2. make dveb_mv = V(E1) - V(E2) in mV, and its slope in uV/C
*   3. print dveb_mv at -40, 27 and 125 C, and its slope at 27 C
*   4. plot v(e1) and v(e2) together, then dveb_mv
*   5. make dveb_mv / T in uV/K (T in kelvin), print it at -40, 27 and 125 C,
*      and plot it together with the ideal value (k/q) ln 8 = 179.2 uV/K
*      (the sweep variable is called temp-sweep; inside an expression write it in double quotes)
* commands you need: dc temp, let, deriv, meas, plot  (all in BGR_reference.pdf)

.endc
.end
