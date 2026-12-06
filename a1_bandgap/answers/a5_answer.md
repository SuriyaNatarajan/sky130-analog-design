# Assignment 5 · Startup · my answers

Fill this in as you go. Sections and marks match the PDF. When done: tell Sensei "check answer 5".
Write the "why" lines yourself; rough is fine.

## 1 · Hand estimate (2 marks)
- (a) VB = ___ V, divider current = ___ µA
- (a) VGS of MS: off state ___ V (on/off?), working ___ V (on/off?)
- (a) Body effect (VSB = VX): ___
- (a) Closest to turning on in normal operation (hot/cold, high/low VDD, corner): ___
- (c) Extra VEB1 from 50 nA: ___ mV → VREF error ___ mV

## 2 · Bet, BEFORE simulating (1 mark)
- No startup, 27 °C: starts? delay: ___
- No startup, −40 °C: faster/slower/never, why: ___
- Most extra supply current: ___
- (c) moves VREF by: ___ mV

## 3 · Build (2 marks)
- R3 I used: ___ kΩ
- Did each run work first time? If not, what broke:

## 4 · Measure (2 marks)
| Run | VREF at 120 µs (V) | delay (µs) | supply current (µA) | startup current |
|---|---|---|---|---|
| 1 · no startup, 27 °C | | | | — |
| 2 · no startup, −40 °C | | | | — |
| 3 · (a), −40 °C | | | | |
| 4 · (b), −40 °C | | | | |
| 5 · (c), −40 °C | | | | 50 nA |

- Bet − result (bet 1): ___ · VREF shift of (c) vs run 3 or 4: ___ mV

## 5 · Explain (3 marks)
- The startup circuit I choose: ___
- Conditions:
- Without a startup circuit, what makes it start, and why that is not enough on a chip (my words):

- Why my circuit over the other two (my words):

- Bet vs result:

## 6 · Stretch (optional, no marks)
- (a) leak at ff / 125 °C / 1.98 V: ___ nA (≤ 10 nA?)
- Real tail (XMT), no startup: delay at 27 °C ___, at −40 °C ___
- Slow 1 ms ramp, no hold: starts? ___
- (b) with a strong PMOS (L = 1): supply current ___, MS off when hot?

## Notes / questions for Sensei
