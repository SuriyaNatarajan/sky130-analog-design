# Assignment 3 · The first flat line · my answers

Fill this in as you go. Sections and marks match the PDF (section 1 is the problem, nothing to fill).
(Answers given in chat on 2026-12-01, one question at a time; written into this file by Sensei in my words, lightly tidied.)

## 2 · Predict, BEFORE simulating (4 marks)
- Part 1 (1 mark): I_PTAT = VT·ln(8)/R2 = 54 mV / 5.4 kΩ → ≈ 10 µA · VEB3: given known point (one PNP, area 1, 10 µA, 27 °C) = 740 mV; correction VT·ln(10 µA/10 µA) = 0 → 0.740 V at 27 °C
- Part 2 (2 marks): VREF = VEB3 + VT·ln(8)·R3/R2 · zero slope at 27 °C: (k/q)·ln(8)·(R3/R2) = −dVEB3/dT.
  A1 slope (constant current) −1.71 mV/°C gives ratio 1.71 mV × 300 / 54 mV ≈ 9.5. More precise: Q3 carries a PTAT current, so add +VT/T (= k/q ≈ +0.086 mV/°C) to the slope → −1.62 mV/°C → ratio ≈ 9.0 → R3 = 9 × 5.4 kΩ = 48.6 kΩ · VREF there: 0.740 + 9 × 0.054 = 1.226 V
- Working (optional): see Part 2.
- Part 3 (1 mark): + input is b (Y) · why: if the currents in all branches rise (a glitch at the PMOS gates), branch 1 (diode only) sees a small voltage increase, branch 2 (R2 + diode) a larger one, so V(b) − V(a) > 0. The PMOS gain is negative (gate up → less current), so the amplifier must have positive gain from b: b is +, a is −.
- Guess 1, VREF still moves over −40…125 °C by: ≈ 3.7 mV (my method: XTI − 1 = 4 because of the PTAT current, zero slope near T0 ≈ 38.8 °C (equal ends), parabola ½·|c|·82.5² with c = −4·(k/q)/315 K = −1.09 µV/°C²; arithmetic done by Sensei).
  Predicted TC ≈ 3.7 mV / (1226 mV × 165 °C) × 1e6 ≈ 18 ppm/°C. (A datasheet would quote this as ±1.85 mV around nominal; the TC uses the full spread.)
- Guess 2, shape: inverted U. The PTAT slope is more or less constant, but the CTAT slope gets stronger and stronger with temperature: before T0 it is PTAT-dominated (build-up phase), after T0 CTAT-dominated (build-down phase).

## 3 · Simulate (3 marks)
- SKIPPED by my choice for now (self-evaluation: no marks). To do later: write the spread and TC lines at `YOUR lines here` in tb_bgr_ideal.sp and run once.

## 4 · Compare (1 mark)
- SKIPPED (no simulation). Simulated values for reference are in BGR_assignment3_filled.pdf.

## 5 · Explain (4 marks, 1 each)
1. Lower: the simulated flattest R3 (47.8 kΩ) is below my Part 2 R3 (48.6 kΩ), because the simulated ΔVEB is 2 % higher than the ideal VT·ln 8 (found in Assignment 2), so less ratio is needed.
   Note: the two R3 set zero slope at different temperatures (mine at 27 °C, the simulated flattest near 38 °C, where the ends are equal). Moving the flat point up needs slightly more PTAT, the opposite direction, but it is the smaller effect.

2. Inverted U. Caused by VEB's curvature (its T·ln T term): R3 cancels the slope only at T0. ΔVEB is straight and adds no bow.

3. VREF = VEB extrapolated to T = 0 (the PTAT part is a line through 0 at 0 K), which approaches Eg, with a −1 penalty (XTI − 1) from the PTAT current, so VREF at the flat point is slightly less than the A1 tangent (1.254 V).

4. Both resistors +10 %: I (PTAT current) drops 10 %, the PTAT voltage (R3/R2)·ΔVEB and its slope stay the same; VEB3 drops by VT·ln(1/1.1) ≈ 2.5 mV (its slope changes only by about 8 µV/°C, negligible), so VREF decreases slightly. Only R3 +10 %: the PTAT part grows 10 %, VREF jumps by tens of mV and becomes more PTAT-ish: the temperature coefficient breaks.

## 6 · Stretch (bonus: 1 mark each; total capped at 14)
- To do in the future.
- Stretch 1, R2 = 10.8 kΩ: (a) predicted ___ µA, flattest R3 ___ kΩ · (b) simulated flattest R3 ___ kΩ · (c) R3/R2 ___ (was ___), why: · (d) VREF at the flat point ___ mV (was ___ mV), why:
- Stretch 2, resistor drift: both × 1.1 → VREF change ___ mV · only R3 × 1.1 → ___ mV · vs my Explain answer (question 4):
- Stretch 3, what I built: v(x) is ___ · v(vref) − v(e3) ___ mV at 27 °C, changes how ___ · VREF = ___ + ___ mV

## Notes / questions
- Wording: "flattest" without a temperature = zero slope at the temperature where the spread is smallest (equal ends), not at 27 °C (now stated on the sheet).
