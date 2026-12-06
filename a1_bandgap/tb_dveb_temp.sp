* Assignment 2: dVEB of two sky130 PNPs at different current densities
* Build first, dissect later. Lock your bet in the Missions app BEFORE running this.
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
dc temp -40 125 5
let dveb_mv = (v(e1) - v(e2)) * 1000
let slope_uv = deriv(dveb_mv) * 1000
meas dc dveb_m40 find dveb_mv at=-40
meas dc dveb_27 find dveb_mv at=27
meas dc dveb_125 find dveb_mv at=125
meas dc slope_27 find slope_uv at=27
plot v(e1) v(e2) xlabel 'temperature (C)' ylabel 'VEB (V)'
plot dveb_mv xlabel 'temperature (C)' ylabel 'dVEB (mV)'
.endc
.end
