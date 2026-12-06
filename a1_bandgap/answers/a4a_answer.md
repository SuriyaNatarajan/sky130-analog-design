# Assignment 4a · When the amplifier is not ideal · my answers

Fill this in as you go. Sections and marks match the PDF (section 1 is the problem, nothing to fill).
"Within 10 %" means: the CHANGE I predicted (from the Given card's reference) is within 10 % of the simulated change (or within 0.3 mV when tiny).

## 2 · Model the amplifier (2 marks)
- My B-source line (paste it from amp_mine.inc):

```

```

- Check 1 (gain, limits): largest difference ___ mV · Check 2 (offset, drift): ___ mV
- Used the recipe instead (yes / no): ___ · if yes, where I got stuck:

## 3a · Finite gain (3 marks)
### Predict, BEFORE simulating
- Part 1 (1 mark), A = 100, VDD 1.8 V:
  - (a) δ = VY − VX = ___ → at 27 °C: ___ mV
  - (b) VREF moves per mV of δ: ___ → ___ mV per mV
  - (c) VREF at 27 °C: ___ mV
  - (d) VREF(125) − VREF(−40): ___ mV
- Part 2 (1 mark), 27 °C, A = 100:
  - (e) VG moves ___ V per V of VDD, because:
  - (f) line regulation: ___ mV/V
- Working (optional):

### Simulate and compare (1 mark)
| A | 30 | 100 | 1000 | 10⁴ |
|---|---|---|---|---|
| VREF at 27 °C (mV) | | | | |
| VREF(125) − VREF(−40) (mV) | | | | |
| spread (mV) | | | | |
| VY − VX at 27 °C (µV) | | | | |
| line regulation (mV/V) | | | | |
| my prediction within 10 %? | | | | |

## 3b · Offset (2 marks)
- Predict (1 mark): (a) VY − VX at VOS = +2 mV: ___ mV · (b) VREF(27), +2 mV: ___ mV · (c) VREF(27), −5 mV: ___ mV · (d) spread: ___ because:

| VOS | −5 mV | −2 mV | 0 | +2 mV | +5 mV |
|---|---|---|---|---|---|
| VREF at 27 °C (mV) | | | | | |
| spread (mV) | | | | | |
| my prediction within 10 %? | | | — | | |

## 3c · Offset drift (2 marks)
- Predict (1 mark), DVOS = +20 µV/°C: (a) VREF(27) ___ mV · (b) extra slope ___ mV/°C · (c) VREF(125) − VREF(−40) ___ mV · (d) spread ___ mV
- (e) with −20 µV/°C, what changes:
- Sketch: done on paper (yes / no) · shapes I expect for 0 / +20 / −20:

| DVOS (µV/°C) | −20 | 0 | +20 |
|---|---|---|---|
| VREF at 27 °C (mV) | | | |
| VREF(125) − VREF(−40) (mV) | | | |
| spread (mV) | | | |
| my prediction within 10 %? | | — | |

## 3d · Swapped inputs (1 mark)
- Predict (½): (a) VG ≈ ___ V · (b) VREF ≈ ___ V · (c) why not "a little":
- Simulate (½): VG = ___ V · VREF = ___ V · branch current = ___ · right?

## 4 · Explain (2 marks, 1 each)
1. Trace it back: which part of VREF (VEB3 or I·R3) each flaw moved, through what, and how much per mV of δ:

2. Which flaw to fear (A = 100, |VOS| = 2 mV, DVOS = 20 µV/°C): ranking for (a) VREF at 27 °C ___ (b) spread ___ (c) line regulation ___ · I'd work on first ___ because:

## 5 · Stretch (bonus: 1 mark each; total capped at 14)
- Stretch 1, gain for 10 mV/V: (a) predicted A ≥ ___ · (b) simulated ___ · (c) ___ dB
- Stretch 2, linear vs my model: (a) δ = ___ mV at A = 100 · (b) ___ % · (c) at VG = 0.2 V bigger / smaller because:
- Stretch 3, ranges: (a) inputs ___ … ___ V · (b) output ___ … ___ V · my meas lines:

## Notes / questions
