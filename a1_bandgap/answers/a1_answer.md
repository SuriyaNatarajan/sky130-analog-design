# Assignment 1 · VEB versus temperature · my answers

Fill this in as you go. Sections and marks match the PDF. When done: tell Sensei "check answer 1".
Write numbers with units. Plain text is fine; math like `dVEB/dT` is fine too.

## 1 · Hand estimate (2 marks)
- My guess for VEB at a few µA: 0.7 (assumed the rule of thumb of silicon) V
- Term 1, VEB/T: 2.333 mV/°C
- Term 2, VT · (1/IS)(dIS/dT): 3.885 mV/°C
- Slope = term 1 − term 2: -1.55 mV/°C
- Working (optional):

## 2 · Bet, BEFORE simulating (1 mark)
- Locked in Missions at (time): bet stated to Sensei in chat at 29 Nov 2026, 12:49 IST (final wording 12:50 IST), before any simulation. Not locked in the Missions app.
- VEB goes (up / down): down
- Slope at 27 °C: -1.55 mV/°C
- VEB at 27 °C: 0.7 V (assumed)
- Straight or curved: curved (it is not perfectly linear)

## 3 · Build (2 marks)
- File I ran (ready one or my own typed copy): ___
- Did it run first time? If not, what broke and how I fixed it:
- Plot saved as (optional, e.g. a1_bandgap/day1_veb.png): `a1_bandgap/plots/day1_veb.png` (made by `plots/plot_day1.py` from the ngspice data; my bet drawn as the red dashed line)

![VEB and its slope vs temperature, with my bet](../plots/day1_veb.png)

## 4 · Measure (2 marks)
| | −40 °C | 27 °C | 125 °C |
|---|---|---|---|
| $V_{EB}$ (V) | 0.851 | 0.740 | 0.565 |
| $dV_{EB}/dT$ (mV/°C) | -1.59 | -1.71 | -1.85 |

- Bet − result: +0.16 mV/°C
- Which term of (3) was off, and why: Term 2 seems to be too off, maybe IS is not well defined in hand calculations.

## 5 · Explain (3 marks)
- Conditions: device sky130_fd_pr__pnp_05v5_W3p40L3p40, current 10u, corner TT, sweep TEMP -40 125 5
- Which effect wins (VT growing or IS growing), and why, in my own words: IS growing wins

- Is the line straight? What does that tell me? it appears straight, but second derivative is slowly decreasing function.

## 6 · Stretch (optional, no marks)
- Slope at 1 µA: -1.91 mV/°C · at 100 µA: -1.48 mV/°C at 27C· steeper or flatter, and why: VBE increases , thus VEB/T increases at constant TEMP , decreases magnitude of slope.
- ff / ss: what moved more, VEB or its slope: slope moved more. (VBE moved +- 5mV approx from 805mV, but slope changed +2 mV/C from its 1.48mV/C at 27C , 100uA IBIAS)

## Notes / questions for Sensei
