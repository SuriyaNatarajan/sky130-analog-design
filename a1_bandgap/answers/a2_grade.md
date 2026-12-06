# Assignment 2 · grade (Sensei, 29 Nov 2026)

**9.5 / 10: pass.** Graded from `a2_answer.md` as it stood at grading time, together with your own statements in chat (the answer file was written down by Sensei at your request, from what you said). Answers added afterwards do not count.

| Section | Marks | Note |
|---|---|---|
| 1 · Hand estimate | 2 / 2 | every expression yours and correct: VT·ln(I/IS), VT·ln(I/8IS), VT·ln 8, "IS gone", (k/q)·ln 8; value 0.18 × 300 ≈ 54 mV |
| 2 · Bet | 1 / 1 | all five stated before simulating: up, ≈ 54 mV, 0.18 mV/°C, straight, no change |
| 3 · Build | 2 / 2 | the ready testbench ran first time (run at your request); you dissected it (why `X`, why a subcircuit) |
| 4 · Measure | 2 / 2 | table complete with units, slope 184.8 µV/°C, bet − result −0.88 mV |
| 5 · Explain | 2.5 / 3 | conditions 1 · why ΔVEB rises and what IS does, plus the comparison with Assignment 1 ("10 times less", opposite sign) 1 · bet vs result 0.5 |

**Why 0.5 off:** you asked exactly the right question ("is it my calculation mistake? is VT not linear?"), but the cause (the base-charge factor qb) was found by Sensei's runs, not stated by you. Full credit needs your own one-line reason.

Learn from (no marks):
- Your own discovery: only the ratio of **current densities** matters (8× current and 8× area gives 0). Keep it; it comes back in every bandgap.
- Your PTAT slope is about 9× smaller than the CTAT slope, with the opposite sign: that ratio is the whole job of Assignment 3.
- Next time, run the testbench yourself once in interactive mode (`ngspice tb_dveb_temp.sp`) to see the two plots.
