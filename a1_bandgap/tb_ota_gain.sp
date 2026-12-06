* Assignment 4: your OTA on its own (open loop): its gain, and the input it needs to put G where the bandgap wants it
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt

VDD vdd 0 1.8
* the same OTA as in tb_bgr_ota.sp: + input = inp (Y in the bandgap), - input = inn (X), output = g
ITAIL vdd tail DC 20u
XMA da inp tail vdd sky130_fd_pr__pfet_01v8_lvt L=1 W=10
XMB g  inn tail vdd sky130_fd_pr__pfet_01v8_lvt L=1 W=10
XMC da da 0 0 sky130_fd_pr__nfet_01v8 L=2 W=4
XMD g  da 0 0 sky130_fd_pr__nfet_01v8 L=2 W=4

* both inputs at the bandgap's X / Y voltage (about 0.74 V at 27 C); sweep the + input around it
VINN inn 0 0.74
VINP inp 0 0.74

.option reltol=1e-6

.control
dc VINP 0.72 0.76 0.0001
let vd_mv = (v(inp) - 0.74) * 1000
let gain = abs(deriv(v(g)) / deriv(v(inp)))
meas dc gain_max max gain
meas dc vd_balanced find vd_mv when v(g)=v(da)
meas dc vd_at_g061 find vd_mv when v(g)=0.61
meas dc vda find v(da) at=0.74
echo "gain_max = open-loop gain (V/V); vd_at_g061 = input difference (mV) needed for G = 0.61 V"
plot v(g) v(da) vs vd_mv xlabel 'V(+) - V(-) (mV)' ylabel 'V'
.endc
.end
