"""Day 1 plot: VEB and its slope vs temperature (from ngspice wrdata), with the hand-estimate bet drawn on top.
usage: python plot_day1.py veb.txt   (columns: temp, veb, temp, slope_mV)"""
import sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

d = np.loadtxt(sys.argv[1])
t, veb, slope = d[:, 0], d[:, 1], d[:, 3]
bet_slope, bet_veb = -1.55, 0.70          # hand estimate, stated 29 Nov 12:49 IST
fig, (a, b) = plt.subplots(1, 2, figsize=(11, 4.2))
a.plot(t, veb, lw=2.2, label="simulation (sky130 PNP, 10 µA, tt)")
a.plot(t, bet_veb + bet_slope * 1e-3 * (t - 27), "--", color="#991b1b", label="your bet: 0.70 V, −1.55 mV/°C")
a.plot([t[0], t[-1]], [veb[0], veb[-1]], ":", color="gray", label="straight line between the ends")
a.set(xlabel="temperature (°C)", ylabel=r"$V_{EB}$ (V)", title=r"$V_{EB}$ vs temperature"); a.grid(alpha=.3); a.legend(fontsize=8)
b.plot(t, slope, lw=2.2, label="simulation")
b.axhline(bet_slope, ls="--", color="#991b1b", label="your bet: −1.55 mV/°C")
b.set(xlabel="temperature (°C)", ylabel=r"$dV_{EB}/dT$ (mV/°C)", title="slope vs temperature"); b.grid(alpha=.3); b.legend(fontsize=8)
fig.tight_layout(); fig.savefig("day1_veb.png", dpi=150)
print("saved day1_veb.png")
