"""Assignment 7: plot VREF vs temperature for tt/ff/ss from the files written by run_corners.sh.
usage: python plot_corners.py [folder with vref_vs_temp_*.txt]   (default: ../)  ->  vref_corners.png"""
import pathlib, sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

src = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).parent.parent)
fig, ax = plt.subplots(figsize=(7, 4))
for c, col in (("tt", "#1f77b4"), ("ff", "#2ca02c"), ("ss", "#d62728")):
    f = src / f"vref_vs_temp_{c}.txt"
    if not f.exists():
        print("missing", f); continue
    d = np.loadtxt(f); t, v = d[:, 0], d[:, 1]
    tc = (v.max() - v.min()) / (v[np.argmin(abs(t - 27))] * (t.max() - t.min())) * 1e6
    ax.plot(t, v, lw=2, color=col, label=f"{c}: {v.min():.1f}–{v.max():.1f} mV, TC ≈ {tc:.0f} ppm/°C")
ax.set(xlabel="temperature (°C)", ylabel=r"$V_{REF}$ (mV)", title="Bandgap reference across corners")
ax.grid(alpha=.3); ax.legend(fontsize=9)
out = pathlib.Path(sys.argv[2]) if len(sys.argv) > 2 else pathlib.Path(__file__).parent / "vref_corners.png"
fig.tight_layout(); fig.savefig(out, dpi=150); print("saved", out)
