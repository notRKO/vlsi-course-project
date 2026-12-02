* basic.sp -- inverters, NOR2, OR2 (needs params.sp)
.subckt inv in out vdd gnd WN=10 WP=20
XP out in vdd vdd PM W={WP}
XN out in gnd gnd NM W={WN}
.ends inv

* reference inverter (FO4) and the brief's sum-bit load inverter
.subckt inv_unit in out vdd gnd
X1 in out vdd gnd inv WN=10 WP=20
.ends inv_unit
.subckt inv_load in out vdd gnd
X1 in out vdd gnd inv WN=10 WP=20
.ends inv_load

.subckt nor2 a b y vdd gnd WN=10 WP=20
XP1 n a vdd vdd PM W={WP} ED=3 ES=5
XP2 y b n vdd PM W={WP} ED=5 ES=3
XN1 y a gnd gnd NM W={WN}
XN2 y b gnd gnd NM W={WN}
.ends nor2
