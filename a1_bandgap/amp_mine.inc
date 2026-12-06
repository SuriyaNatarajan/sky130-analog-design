* Assignment 4a, Section 2: MY behavioural amplifier.
* Pins: inp = + input, inn = - input, out = output (to ground).
* Knobs (set from the testbench): A = gain (V/V), VOS = input offset at 27 C (V), DVOS = offset drift (V per C).
.subckt amp inp inn out params: A=1e4 VOS=0 DVOS=0
* Replace the {0.9} with your expression. Useful: v(inp), v(inn), A, VOS, DVOS,
* temper (the simulation temperature in C), and functions such as tanh(), exp(), min(), max().
Bout out 0 V = {0.9}
.ends amp
