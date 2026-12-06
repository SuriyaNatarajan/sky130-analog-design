* Assignment 4a, Section 3d: swapped inputs. One change: the amplifier's inputs are exchanged (gain 1e4, no offset).
* Write your predictions BEFORE running this.
.lib ~/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.param R2val = 5.4k
* your flattest R3 from Assignment 3:
.param R3val = 47.8k
.param A    = 1e4
.param VOS  = 0
.param DVOS = 0

.include bgr_core.inc
.include amp_mine.inc
.include amp_ref.inc

* SWAPPED: + input on X, - input on Y (the other sections have Y on +, X on -).
* Your model (amp_mine.inc) is on. Stuck? Move the * to the other line to use the recipe instead.
XAMP x y g amp     A={A} VOS={VOS} DVOS={DVOS}
*XAMP x y g amp_ref A={A} VOS={VOS} DVOS={DVOS}

* the same starting guess as the other sections: the solver starts near the working point
.nodeset v(g)=0.6 v(x)=0.7 v(y)=0.7 v(vref)=1.2
.option reltol=1e-6

.control
op
let i_na = (v(y) - v(e2)) / 5.4e3 * 1e9
echo "SWAPPED: G = $&v(g) V, VREF = $&v(vref) V, X = $&v(x) V, Y = $&v(y) V, branch current = $&i_na nA"
.endc
.end
