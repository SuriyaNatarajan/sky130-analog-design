# Assignment 4 · Your own amplifier · my answers

Fill this in as you go. Sections and marks match the PDF. When done: tell Sensei "check answer 4".
Write the "why" lines yourself; rough is fine.

## 1 · Hand estimate (2 marks)
- Open-loop gain A (gain_max): ___ V/V
- Output with equal inputs, V(da): ___ V
- δ = VY − VX needed for G ≈ 0.61 V: ___ → ___ mV (check: vd_at_g061 = ___ mV)
- ΔVREF caused by δ (my 3b rule, my R3): ___ mV
- Line regulation expected from A: ___ mV/V
- Working (optional):

## 2 · Bet, BEFORE simulating the bandgap (1 mark)
- VREF shift vs ideal (same R3): ___ mV
- Offset at 27 °C inside the bandgap: ___ mV
- Flatter / same / less flat: ___
- Re-tuned R3 higher or lower: ___
- Spec rows this OTA will fail: ___

## 3 · Build (2 marks)
- R3 I started from (my Assignment 3 value): ___ kΩ
- My re-tune list: ___ · refined list: ___
- Did both files run first time? If not, what broke:

## 4 · Measure (2 marks)
| | ideal (Assignment 3) | my OTA |
|---|---|---|
| R3 used | ___ kΩ | same |
| VREF at 27 °C (mV) | | |
| max − min (mV) | | |
| VY − VX at 27 °C (µV) | ≈ 0 | |

- Shift: ___ mV · formula with the measured offset: ___ mV
- After re-tuning: best R3 ___ kΩ, VREF ___ mV, max − min ___ mV

| Spec | My target (3b) | This OTA | Meets it? |
|---|---|---|---|
| Gain A | | | |
| Offset VY − VX | | | |
| Line regulation (mV/V) | ≤ 10 | | |
| Input range (X: −40 … 125 °C) | | | |
| Output range (G: temperature, VDD) | | | |
| Tail headroom at −40 °C (1.8 − tail_m40) | ≥ 0.15 V | | |

## 5 · Explain (3 marks)
- Conditions (what changed from Assignment 3, corner, sweep):
- Why a small offset becomes a bigger output error, and why changing R3 helps (my words):

- Limits: which rows fail and what in the circuit causes each (also copied into ~/analog_lab/a1_bandgap/limits.md):

- Bet vs result:

## 6 · Stretch (optional, no marks)
- Offset vs temperature: constant or not, and what it says:
- Stronger NMOS mirror (W = 32): offset ___ µV, flatness:
- Longer devices (L × 4): gain ___, offset ___, tail headroom ___ → which limit moved, which appeared:

## Notes / questions for Sensei
