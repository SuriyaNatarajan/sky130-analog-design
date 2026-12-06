# Bandgap reference in sky130

> Five-line summary (optional): what it adds, why it is flat, the main numbers, two weaknesses.

## Goal
___ (one paragraph: what a bandgap reference is for)

## Circuit
![bandgap core](plots/bandgap_core.svg)

![OTA](plots/ota.svg)

___ (one paragraph: VEB falls with temperature, ΔVEB rises, R3/R2 weighs them; the amplifier forces X = Y; the startup circuit)

| Part | Value |
|---|---|
| Supply | ___ V |
| R2, R3 | ___ kΩ, ___ kΩ |
| PNP ratio | ___ : 1 |
| PMOS current sources | ___ |
| OTA | ___ |
| Startup | ___ |

## Results
| Day | What | Number (with units and conditions) |
|---|---|---|
| 1 | VEB slope at 27 °C | ___ |
| 2 | ΔVEB at 27 °C and slope | ___ |
| 3 | best R3, VREF (ideal amplifier) | ___ |
| 4 | offset, shift, re-tuned R3 and VREF (OTA) | ___ |
| 5 | VREF from "off": without / with startup | ___ |
| 6 | TC at tt / ff / ss | ___ |

![VREF across corners](plots/vref_corners.png)

## What broke
- ___

## Limits and next steps
- ___
