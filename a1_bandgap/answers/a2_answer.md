# Assignment 2 · ΔVEB versus temperature · my answers

Fill this in as you go. Sections and marks match the PDF. When done: tell Sensei "check answer 2".
Write numbers with units. Plain text is fine; math like `dVEB/dT` is fine too.

## 1 · Hand estimate (2 marks)
- VEB,1 (one transistor): VT·ln(I/IS)
- VEB,8 (eight in parallel, saturation current 8 × IS): VT·ln(I/(8·IS))
- ΔVEB = VEB,1 − VEB,8: VT·ln(8)  →  ≈ 54 mV at 300 K (= 0.18 mV/K × 300.15 K)
- What happened to IS: it cancels. IS ∝ Area·T^2.5·exp(−Eg/kT); Q8 is 8 identical PNPs in parallel, so IS8 = 8·IS1, and both have the same T-dependence, so the ratio IS8/IS1 = 8 at every temperature and drops out.
- d(ΔVEB)/dT: (k/q)·ln(8)  →  0.18 mV/°C
- Working (optional): ln a − ln b = ln(a/b), equal current I in both branches. Note: 0.18 mV/°C is about 10 times smaller than the CTAT slope of VEB from Assignment 1.

## 2 · Bet, BEFORE simulating (1 mark)
- Locked in Missions at (time): not locked (optional); bet written here before simulating
- ΔVEB goes (up / down): up
- ΔVEB at 27 °C: ≈ 54 mV
- Slope at 27 °C: 0.18 mV/°C
- Straight or curved: straight
- If both currents doubled, ΔVEB would: not change

## 3 · Build (2 marks)
- File I ran (ready one or my own typed copy): tb_dveb_temp.sp (the ready one), batch mode
- Did it run first time? If not, what broke and how I fixed it: yes, first time. Two harmless warnings (sky130 subckt `m=` note; `plot` skipped in batch mode).

## 4 · Measure (2 marks)
| | −40 °C | 27 °C | 125 °C |
|---|---|---|---|
| ΔVEB (mV) | 42.54 | 54.88 | 73.10 |
| T (K) | 233.15 | 300.15 | 398.15 |
| ΔVEB / T (µV/K) | 182.4 | 182.8 | 183.6 |

- Slope at 27 °C: 184.8 µV/°C
- Bet − result (ΔVEB at 27 °C): 54 − 54.88 = −0.88 mV (exact hand formula 53.79 mV → −1.09 mV)
- What the last row tells me: ΔVEB/T is almost constant (182.4 → 182.8 → 183.6 µV/K), so ΔVEB ∝ T: PTAT, a straight line that would reach 0 at 0 K. The small rise (0.7 %) and the ~2 % excess over the ideal (k/q)·ln 8 = 179.2 µV/K come from the transistor not being ideal (see §5).

## 5 · Explain (3 marks)
- Conditions: device sky130_fd_pr__pnp_05v5_W3p40L3p40 (substrate PNP, diode-connected), number in parallel 8 (vs 1), current per branch 10 µA (1.25 µA per Q8 transistor), corner tt, sweep −40 … 125 °C in 5 °C steps
- Why ΔVEB changes with temperature the way it does, and what role IS plays, in my own words:
  IS is huge and grows fast with T (∝ Area·T^2.5·exp(−Eg/kT)), but Q8 has 8× the area, so IS8 = 8·IS1 at every temperature and IS cancels in the subtraction. What is left is VT·ln 8 = (k/q)·ln 8·T: only physics constants and a ratio set by layout, so ΔVEB rises linearly with absolute temperature. What really matters is the ratio of current densities: 8× current AND 8× area would give ΔVEB = 0.

- Compared with Assignment 1 (sign and size of the slope): opposite sign (+0.185 mV/°C vs VEB's −1.71 mV/°C) and about 9–10× smaller. That is the problem a bandgap must solve: the PTAT term has to be scaled up to cancel the CTAT slope.

## 6 · Stretch (optional, no marks)
- ΔVEB at 1 µA: ___ mV · at 100 µA: ___ mV · why:
- ff / ss: what moved, compared with VEB in Assignment 1:
- Ratio 4 instead of 8: predicted ___ mV, simulated ___ mV

- Bet vs result: bet 54 mV vs 54.88 mV (−0.88 mV); slope bet 0.18 vs 0.185 mV/°C. Not an arithmetic error (exact formula: 53.79 mV). My formula assumes ideal transistors: the β difference between branches was checked and is negligible (IC1/IC8 = 1.000); ~90 % of the 2 % gap is the model's base-charge factor qb (IKF high-injection + VAR terms), because Q1 runs at 8× the current density of each Q8 transistor; the rest is series resistance and nf.

## Notes / questions for Sensei
