* Assignment 4a, Section 2: does my amplifier model meet its specification?
* The amplifier alone: the - input sits at 0.7 V, the + input at 0.7 V + vin. Gain A = 100 for all checks.
* Each check prints PASS or FAIL. The shape between the limits is your choice: only these properties are tested.
.include amp_mine.inc
.param A    = 100
.param VOS  = 0
.param DVOS = 0

VINN inn 0 0.7
VIN  inp inn 0
XMINE inp inn out amp A={A} VOS={VOS} DVOS={DVOS}

.control
* check 1: rest point. vin = 0, no offset: out should be 0.9 V
op
let rest = v(out)
if abs(rest - 0.9) < 1m
  echo "CHECK 1 rest point : PASS  (out = $&rest V at zero input)"
else
  echo "CHECK 1 rest point : FAIL  (out = $&rest V at zero input, should be 0.9 V)"
end
* check 2: gain. the slope of out near zero input should be A = 100
dc VIN -0.2m 0.2m 0.01m
meas dc o_hi find v(out) at=0.1m
meas dc o_lo find v(out) at=-0.1m
let slope = (o_hi - o_lo) / 0.2m
if abs(slope / 100 - 1) < 0.02
  echo "CHECK 2 gain       : PASS  (slope = $&slope V/V)"
else
  echo "CHECK 2 gain       : FAIL  (slope = $&slope V/V, should be 100)"
end
* check 3: limits. vin from -1 V to +1 V: out must stay within 0 ... 1.8 V and get close to both
dc VIN -1 1 1m
meas dc o_max max v(out)
meas dc o_min min v(out)
if (o_max < 1.801) & (o_min > -0.001) & (o_max > 1.7) & (o_min < 0.1)
  echo "CHECK 3 limits     : PASS  (out from $&o_min to $&o_max V)"
else
  echo "CHECK 3 limits     : FAIL  (out from $&o_min to $&o_max V: must stay within 0 ... 1.8 V and reach near both)"
end
* check 4: offset. VOS = 2 mV: out should be back at 0.9 V when vin = -2 mV
alterparam VOS = 2m
reset
dc VIN -5m 5m 0.01m
meas dc v_bal when v(out)=0.9
let v_bal_mv = v_bal * 1000
if abs(v_bal + 2m) < 20u
  echo "CHECK 4 offset     : PASS  (out = 0.9 V at vin = $&v_bal_mv mV)"
else
  echo "CHECK 4 offset     : FAIL  (out = 0.9 V at vin = $&v_bal_mv mV, should be -2 mV)"
end
* check 5: drift. VOS = 0, DVOS = 20 uV/C: the balance point should move to -1.96 mV at 125 C and +1.34 mV at -40 C
* (each result is checked right away: a new analysis clears the previous one's numbers)
alterparam VOS = 0
alterparam DVOS = 20u
reset
option temp=125
dc VIN -5m 5m 0.01m
meas dc b_hot when v(out)=0.9
let b_hot_mv = b_hot * 1000
if abs(b_hot_mv + 1.96) < 0.02
  echo "CHECK 5 drift 125 C: PASS  (out = 0.9 V at vin = $&b_hot_mv mV)"
else
  echo "CHECK 5 drift 125 C: FAIL  (out = 0.9 V at vin = $&b_hot_mv mV, should be -1.96 mV)"
end
option temp=-40
dc VIN -5m 5m 0.01m
meas dc b_cold when v(out)=0.9
let b_cold_mv = b_cold * 1000
if abs(b_cold_mv - 1.34) < 0.02
  echo "CHECK 5 drift -40 C: PASS  (out = 0.9 V at vin = $&b_cold_mv mV)"
else
  echo "CHECK 5 drift -40 C: FAIL  (out = 0.9 V at vin = $&b_cold_mv mV, should be +1.34 mV)"
end
plot v(out) xlabel 'vin (V)' ylabel 'out (V)' title 'your amplifier at -40 C (A = 100, drift 20 uV/C)'
option temp=27
.endc
.end
