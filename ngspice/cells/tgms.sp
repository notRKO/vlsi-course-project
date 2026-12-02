* tgms.sp -- positive-edge TG master-slave flop, same ports as hlff (d clk q qb vdd gnd).
* Master transparent at clk=0: d -TG1-> m -INV-> mb -INV-> mt, mt -TG2(clocked, weak)-> m.
* Slave transparent at clk=1, dual rail: mb -TG3-> s, mt -TG4-> sb; weak cross-coupled keeper s/sb.
* Q = INV(s), Qb = INV(sb): one inverter after the slave TG on both outputs.
.subckt tgms d clk q qb vdd gnd WT1=10 WM=10 WMP=20 WT3=12 WQN=20 WQP=40 WQBN=20 WQBP=40
+ WCN=8 WCP=16
Xc clk clkb vdd gnd inv WN={WCN} WP={WCP}
XT1n d clkb m gnd NM W={WT1}
XT1p d clk m vdd PM W={WT1}
Xm1 m mb vdd gnd inv WN={WM} WP={WMP}
Xm2 mb mt vdd gnd inv WN={WM} WP={WMP}
XT2n mt clk m gnd NM W=4
XT2p mt clkb m vdd PM W=4
XT3n mb clk s gnd NM W={WT3}
XT3p mb clkb s vdd PM W={WT3}
XT4n mt clk sb gnd NM W={WT3}
XT4p mt clkb sb vdd PM W={WT3}
Xk1 s sb vdd gnd inv WN=4 WP=4
Xk2 sb s vdd gnd inv WN=4 WP=4
Xq s q vdd gnd inv WN={WQN} WP={WQP}
Xqb sb qb vdd gnd inv WN={WQBN} WP={WQBP}
.ends tgms
