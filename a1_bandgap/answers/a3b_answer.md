# Assignment 3b · When the amplifier is not ideal · my answers

Fill this in as you go. Sections and marks match the PDF. When done: tell Sensei "check answer 3b".
Write numbers with units. Write the "why" lines yourself; rough is fine.

## 1 · Hand estimate (2 marks)
- I·R2 when VY − VX = δ: ___
- ΔVREF caused by δ: ___  →  ___ mV per mV of δ
- Finite gain: δ needed for G = 0.6 V: ___  →  at A = 100: ___ mV
- Line regulation: ___  →  at A = 100: ___ mV/V
- Drift 20 µV/°C → extra VREF slope: ___ mV/°C
- Think first (no marks), level / slope / both / worse: gain ___ · offset ___ · drift ___ · swapped ___

## 2 · Bet, BEFORE simulating (1 mark)
- Swapped inputs: VREF ≈ ___ V, because ___
- Smallest gain A for line regulation < 10 mV/V: ___
- +2 mV offset moves VREF by: ___ mV
- Constant offset makes VREF less flat (yes / no): ___
- Part 2: trim removes completely ___ · not at all ___
- Part 2: runs per round once gain is finite: ___

## 3 · Build (2 marks)
- R3val I used: ___ kΩ (my best from Assignment 3)
- Did both files run first time? If not, what broke and how I fixed it:

## 4 · Measure (2 marks)
### Part 1
- X: ___ V (−40 °C), ___ V (125 °C) · G: ___ V (−40 °C), ___ V (125 °C)

| A | 30 | 100 | 1000 | 10⁴ |
|---|---|---|---|---|
| VREF at 27 °C (mV) | | | | |
| max − min (mV) | | | | |
| VY − VX at 27 °C (µV) | | | | |
| line regulation (mV/V) | | | | |

- Swapped: VREF = ___ V, G = ___ V

| VOS | −5 mV | −2 mV | 0 | +2 mV | +5 mV |
|---|---|---|---|---|---|
| VREF at 27 °C (mV) | | | | | |
| max − min (mV) | | | | | |

- Drift: max − min = ___ mV · Bet − result (bet 3): ___ mV

### Part 2 · pass log (one line per run)
| Round | Pass | Knob + list I tried | What I saw (VREF, max − min) | What I decided |
|---|---|---|---|---|
| 1 | 1 | | | |
| | | | | |
| 2 | 1 | | | |
| | | | | |
| 3 | 1 | | | |
| | | | | |

| Round | Before: VREF / max − min (mV) | Final R3 (kΩ) | Final VTRIM (mV) | Final VREF / max − min (mV) | Line reg (mV/V) | Passes |
|---|---|---|---|---|---|---|
| 1 | | | | | | |
| 2 | | | | | | |
| 3 | | | | | | |

## 5 · My amplifier spec + explain (3 marks)
| Spec | My number | From which measurement, and how |
|---|---|---|
| Gain A ≥ | ___ V/V (___ dB) | |
| Offset VOS ≤ | ___ mV | |
| Input range | ___ … ___ V | |
| Output range (G) | ___ … ___ V | |
| Which input goes to Y | ___ | |

- What a constant offset did to the VREF curve, what a drift did, and why the difference (my words):

- Why the swapped inputs end where they end (my words):

- Part 2: what each knob changed; which I trimmed first in rounds 2 and 3, and what the other order would cost (my words):

- Part 2: what broke in each new round and why; which number no trim could fix, and what that says about trim vs spec (my words):

- Bet vs result:

## 6 · Stretch (optional, no marks)
- Cheap tester (27 °C + 85 °C only), round 3: R3 ___ kΩ → max − min ___ mV
- Without .nodeset, op found: ___ → does that prove it starts?

## Notes / questions for Sensei
