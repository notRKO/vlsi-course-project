* hlff.sp -- hybrid latch flip-flop (spec 4.2). Q = D captured at clk rise.
* Transparent while clk=1 AND ckd=1 (ckd = clk delayed + inverted through 3 inverters).
* Size params: D stage (WDN/WDP), clock stage (WCN/WCP), stage 2 (WXP/WYN),
* output inverters Qb (WQBN/WQBP) and Q (WQN/WQP), pulse inverters (WIN/WIP).
* Defaults are the input-flop sizing from the B3 sweep (spec start: WDN=WCN=18, WXP=20,
* WYN=24, pulse inverters 6/12 -- that start point failed to capture a 1 within the pulse).
.subckt hlff d clk q qb vdd gnd WDN=40 WDP=10 WCN=40 WCP=10 WXP=30 WYN=16
+ WQBN=10 WQBP=20 WQN=20 WQP=40 WIN=6 WIP=8
Xi1 clk k1 vdd gnd inv WN={WIN} WP={WIP}
Xi2 k1 k2 vdd gnd inv WN={WIN} WP={WIP}
Xi3 k2 ckd vdd gnd inv WN={WIN} WP={WIP}
* stage 1: x = NAND3(clk, ckd, d), d on top of the stack
XP1 x clk vdd vdd PM W={WCP}
XP2 x ckd vdd vdd PM W={WCP}
XP3 x d vdd vdd PM W={WDP}
XN1 x d n1 gnd NM W={WDN} ED=5 ES=3
XN2 n1 clk n2 gnd NM W={WCN} ED=3 ES=3
XN3 n2 ckd gnd gnd NM W={WCN} ED=3 ES=5
* stage 2: y pulled up by x, pulled down by x.clk.ckd
XP4 y x vdd vdd PM W={WXP}
XN4 y x m1 gnd NM W={WYN} ED=5 ES=3
XN5 m1 clk m2 gnd NM W={WYN} ED=3 ES=3
XN6 m2 ckd gnd gnd NM W={WYN} ED=3 ES=5
* weak keeper on y
Xk1 y yk vdd gnd inv WN=4 WP=4
Xk2 yk y vdd gnd inv WN=4 WP=4
* outputs
Xqb y qb vdd gnd inv WN={WQBN} WP={WQBP}
Xq qb q vdd gnd inv WN={WQN} WP={WQP}
.ends hlff
