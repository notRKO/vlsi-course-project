.subckt hlff d clk q qb vdd gnd WDN=40 WDP=10 WCN=40 WCP=10 WXP=30 WYN=16
+ WQBN=10 WQBP=20 WQN=20 WQP=40 WIN=6 WIP=8
Xi1 clk k1 vdd gnd inv WN={WIN} WP={WIP}
Xi2 k1 k2 vdd gnd inv WN={WIN} WP={WIP}
Xi3 k2 ckd vdd gnd inv WN={WIN} WP={WIP}
XP1 x clk vdd vdd PM W={WCP}
XP2 x ckd vdd vdd PM W={WCP}
XP3 x d vdd vdd PM W={WDP}
XN1 x d n1 gnd NM W={WDN} ED=5 ES=3
XN2 n1 clk n2 gnd NM W={WCN} ED=3 ES=3
XN3 n2 ckd gnd gnd NM W={WCN} ED=3 ES=5
XP4 y x vdd vdd PM W={WXP}
XN4 y x m1 gnd NM W={WYN} ED=5 ES=3
XN5 m1 clk m2 gnd NM W={WYN} ED=3 ES=3
XN6 m2 ckd gnd gnd NM W={WYN} ED=3 ES=5
Xk1 y yk vdd gnd inv WN=4 WP=4
Xk2 yk y vdd gnd inv WN=4 WP=4
Xqb y qb vdd gnd inv WN={WQBN} WP={WQBP}
Xq qb q vdd gnd inv WN={WQN} WP={WQP}
.ends hlff
