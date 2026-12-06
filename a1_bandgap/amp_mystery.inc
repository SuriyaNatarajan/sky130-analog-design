* Assignment 3b, part 2: the mystery amplifiers (round 1, 2, 3).
* Please DON'T read past this line before Sensei grades 3b: a real chip never tells you its numbers,
* you find them from what you measure.
*
*
*
*
*
*
*
*
*
*
*
*
*
*
*
*
*
*
.subckt amp_mystery out inp inn round=1 trim=0
.param k1 = {round < 1.5 ? 4 : 2.176091259}
.param k2 = {-(31e-4)}
.param k3 = {round > 2.5 ? 0.25e-4 : 0}
Bm out 0 V = {0.9 + 0.9*tanh(pwr(10, k1)*((v(inp) - v(inn)) + k2 + k3*(temper - 27) + trim)/0.9)}
.ends amp_mystery
