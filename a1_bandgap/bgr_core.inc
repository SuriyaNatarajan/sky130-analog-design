* Assignment 4a: the bandgap core of Assignment 3 WITHOUT its amplifier (the testbench adds one).
* Nodes: x (Q1 branch), y (R2 + Q2 branch), vref (R3 + Q3 branch), g (the PMOS gates), vdd.
* Uses .param R2val and R3val from the testbench.
VDD vdd 0 1.8
XM1 x    g vdd vdd sky130_fd_pr__pfet_01v8 L=2 W=20
XM2 y    g vdd vdd sky130_fd_pr__pfet_01v8 L=2 W=20
XM3 vref g vdd vdd sky130_fd_pr__pfet_01v8 L=2 W=20
XQ1 0 0 x sky130_fd_pr__pnp_05v5_W3p40L3p40
R2 y e2 {R2val}
XQ2a 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2b 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2c 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2d 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2e 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2f 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2g 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
XQ2h 0 0 e2 sky130_fd_pr__pnp_05v5_W3p40L3p40
R3 vref e3 {R3val}
XQ3 0 0 e3 sky130_fd_pr__pnp_05v5_W3p40L3p40
