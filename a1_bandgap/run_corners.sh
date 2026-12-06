#!/bin/bash
# Assignment 6: run tb_bgr_final.sp at the tt, ff and ss corners (in parallel, about a minute) and print VREF for each.
cd "$(dirname "$0")"
for c in tt ff ss; do
  sed -E "s/(sky130\.lib\.spice) [a-z]+$/\1 $c/; s/wrdata vref_vs_temp.txt/wrdata vref_vs_temp_$c.txt/" tb_bgr_final.sp > /tmp/tb_bgr_$c.sp
  grep -q "sky130.lib.spice $c\$" /tmp/tb_bgr_$c.sp || { echo "could not set corner $c"; exit 1; }
  ngspice -b /tmp/tb_bgr_$c.sp < /dev/null > /tmp/tb_bgr_$c.log 2>&1 &
done
wait
for c in tt ff ss; do
  echo "== $c"
  grep -E "^vref_(27|max|min)" /tmp/tb_bgr_$c.log | awk '{printf "  %-9s = %s mV\n", $1, $3}'
done
