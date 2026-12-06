* Assignment 4a: the RECIPE amplifier (fallback). Try writing your own first (amp_mine.inc).
.subckt amp_ref inp inn out params: A=1e4 VOS=0 DVOS=0
Bout out 0 V = {1.8/(1 + exp(-2.2222222*A*(v(inp) - v(inn) + VOS + DVOS*(temper - 27))))}
.ends amp_ref
