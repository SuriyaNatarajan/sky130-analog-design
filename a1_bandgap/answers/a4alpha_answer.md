# Assignment 4 alpha · When the amplifier is not ideal · my answers

Fill this in as you go. Sections and marks match the PDF (section 1 is the problem, nothing to fill).
"Within 10 %" means: the CHANGE I predicted (from the Given card's reference) is within 10 % of the simulated change (or within 0.3 mV when tiny).

## 2 · Model the amplifier (2 marks)
- My B-source line (paste it from amp_mine.inc):

```

```

- tb_4a_ampcheck.sp: check 1 ___ · 2 ___ · 3 ___ · 4 ___ · 5 ___ (PASS / FAIL)
- Used the recipe instead (yes / no): ___ · if yes, where I got stuck:

## 3a · Offset (2 marks)
### Predict, BEFORE simulating (1 mark)
- (a) VY − VX at VOS = +2 mV: −2 mV (VY − VX = −VOS)
- (b) VREF moves per mV of VY − VX: expression (R3/R2)·(VY − VX), i.e. ΔVREF = −(R3/R2)·VOS → 47.8/5.4 = 8.85 mV per mV
- (c) VREF(27): +2 mV → 1204.9 mV (−2 × 8.85 = −17.7) · −5 mV → 1266.9 mV (+5 × 8.85 = +44.3)
- (d) spread: same, because it acts like a constant offset on VREF (provided VOS is temperature independent)
- Working (optional): δ = −VOS → ΔI = δ/R2 → the mirror copies ΔI into the R3 branch → ΔVREF = (R3/R2)·δ
- (Written in by Sensei from my chat answers, 2026-12-02.)

### Simulate and compare (1 mark)
| VOS | −5 mV | −2 mV | 0 | +2 mV | +5 mV |
|---|---|---|---|---|---|
| VREF at 27 °C (mV) | | | | | |
| spread (mV) | | | | | |
| my prediction within 10 %? | | | — | | |

### Think further (no marks)
- (a) what my hand method left out:
- (b) why ours has no "1 +":

## 3b · Offset drift (2 marks)
- Predict (1 mark), DVOS = +20 µV/°C:
  - (a) VREF(27): same as the reference, 1222.6 mV (the offset is 0 at 27 °C)
  - (b) extra slope: ΔVREF = −(R3/R2)·DVOS·(T − 27 °C) → slope −(R3/R2)·DVOS = −8.85 × 20 µV/°C = −0.177 mV/°C
  - (c) VREF(125) − VREF(−40): simply a subtraction, no longer ≈ 0 as in A3. Ignore the bow: −40 °C end: VOS = −1.34 mV → VREF +11.9 mV; 125 °C end: VOS = +1.96 mV → VREF −17.3 mV. So 0.2 − 17.3 − 11.9 = −29.0 mV
  - (d) spread: first try 5.2 mV (added the input offsets 1.34 and 1.96 mV without the factor). Corrected: the tilt (12–17 mV at the ends) is much bigger than the 3.2 mV bow, so the max is at −40 °C and the min at 125 °C: 1231.4 − 1202.4 ≈ 29.0 mV
- (e) with −20 µV/°C: (a) same · (b) and (c) flip sign (+0.177 mV/°C, ≈ +29.4 mV) · (d) about the same size, but now 125 °C is the high end
- (Written in by Sensei from my chat answers, 2026-12-02. Numbers in (b)–(d) computed by Sensei with my method and the 3a factor 8.85.)
- Sketch: done on paper (yes / no) · shapes I expect for 0 / +20 / −20:

| DVOS (µV/°C) | −20 | 0 | +20 |
|---|---|---|---|
| VREF at 27 °C (mV) | | | |
| VREF(125) − VREF(−40) (mV) | | | |
| spread (mV) | | | |
| my prediction within 10 %? | | — | |

- Think further (no marks): does drift always make it worse? Could it make the spread smaller?

## 3c · Finite gain (3 marks)
Assumption (from the sheet): VG stays at its Given-card value.

### Predict, BEFORE simulating
- Part 1 (1 mark), 27 °C, A = 100:
  - (a) δ = VY − VX: the amplifier needs 0.9 + A·δ = VG, so δ = (VG − 0.9)/A → (0.607 − 0.9)/100 = −2.93 mV
  - (b) VREF at 27 °C: substitute (a) into 3a (δ acts like an offset): 1222.6 + 8.85 × (−2.93) = 1196.7 mV
  - (c) smallest A for |δ| < 0.5 mV: same as Razavi's (VDD − |VGS|)/Ve < A1, with our rest point: A > |VG − 0.9|/Ve = 0.293/0.5 mV → A ≥ 586
- Part 2 (1 mark), 27 °C, A = 100:
  - (d) VG moves 1 V per V of VDD (a small change, a slope), because the core needs the same current, so VSG stays put and VG follows VDD
  - (e) line regulation: Δδ = ΔVG/A ≈ ΔVDD/A → ΔI = Δδ/R2 → ΔVREF = ΔI·(R3 + 1/gm3), 1/gm3 = Q3's diode. So 5.5 + (R3 + 1/gm3)/(A·R2) = 5.5 + 9.32/100 × 1000 = 98.7 mV/V
- (Written in by Sensei from my chat answers, 2026-12-02. Numbers in (a), (b), (c), (e) computed by Sensei with my expressions.)
- Working (optional):

### Simulate and compare (1 mark)
| A | 30 | 100 | 1000 | 10⁴ |
|---|---|---|---|---|
| VY − VX at 27 °C (µV) | | | | |
| VREF at 27 °C (mV) | | | | |
| line regulation (mV/V) | | | | |
| \|δ\| < 0.5 mV? | | | | |
| my prediction within 10 %? | | | | |

- Does the yes / no row agree with my (c)?
- Think further (no marks): gain "high enough" for ≤ 2 mV/V worse than ideal: A ≥ ___

## 3d · Swapped inputs (1 mark)
- Predict (½): (a) VG ≈ ___ V · (b) VREF ≈ ___ V · (c) which loop wins, and why not "a little":
- Simulate (½): VG = ___ V · VREF = ___ V · branch current = ___ · right?

## 4 · Explain (2 marks, 1 each)
1. Trace it back: which part of VREF (VEB3 or I·R3) each flaw moved, through what, and how much per mV of δ:

2. Check a common claim: (a) A = ___ (___ dB) · (b) true at 40 dB? ___ at 100 dB? ___ · (c) I'd work on first ___ because:

## 5 · Stretch (bonus: 1 mark each; total capped at 14)
- Stretch 1, gain for 10 mV/V: (a) predicted A ≥ ___ · (b) simulated ___ · (c) ___ dB
- Stretch 2, ranges: (a) inputs ___ … ___ V · (b) output ___ … ___ V · my meas lines:

## Notes / questions
