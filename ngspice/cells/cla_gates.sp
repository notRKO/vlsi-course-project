* cla_gates.sp -- static CLA cells (6T TG XOR, AOI21, AOI321). Needs params, basic, static.
* xor6: y = a XOR b. a = data input (late signal), b/bb = control (early, both polarities driven).
* b=0: TG passes a. b=1: pseudo-inverter powered from b (top) and bb (bottom) gives NOT a.
* XNOR = same cell with b and bb swapped.
.subckt xor6 a b bb y vdd gnd WTN=12 WTP=12 WIN=12 WIP=24
XTN a bb y gnd NM W={WTN}
XTP a b y vdd PM W={WTP}
XIP y a b vdd PM W={WIP}
XIN y a bb gnd NM W={WIN}
.ends xor6

* aoi21: y = NOT(a + b.c). c sits next to the rail (early input).
.subckt aoi21 a b c y vdd gnd WNA=12 WNB=24 WP=48
XN1 y a gnd gnd NM W={WNA}
XN2 y b n gnd NM W={WNB} ED=5 ES=3
XN3 n c gnd gnd NM W={WNB} ED=3 ES=5
XP1 y a m vdd PM W={WP} ED=5 ES=3
XP2 m b vdd vdd PM W={WP} ED=3 ES=5
XP3 m c vdd vdd PM W={WP} ED=3 ES=5
.ends aoi21

* aoi321: y = NOT(a + b.c + d.e.f). f next to the rail (early input c0).
.subckt aoi321 a b c d e f y vdd gnd WN=10 WP=20
XN1 y a gnd gnd NM W={WN}
XN2 y b n1 gnd NM W={2*WN} ED=5 ES=3
XN3 n1 c gnd gnd NM W={2*WN} ED=3 ES=5
XN4 y d n2 gnd NM W={3*WN} ED=5 ES=3
XN5 n2 e n3 gnd NM W={3*WN} ED=3 ES=3
XN6 n3 f gnd gnd NM W={3*WN} ED=3 ES=5
XP1 y a m1 vdd PM W={3*WP} ED=5 ES=3
XP2 m1 b m2 vdd PM W={3*WP} ED=3 ES=3
XP3 m1 c m2 vdd PM W={3*WP} ED=3 ES=3
XP4 m2 d vdd vdd PM W={3*WP} ED=3 ES=5
XP5 m2 e vdd vdd PM W={3*WP} ED=3 ES=5
XP6 m2 f vdd vdd PM W={3*WP} ED=3 ES=5
.ends aoi321
