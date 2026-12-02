.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0in clk clke s0 s1 s2 s3 cout c4x vdd gnd
Rx c4x gnd 1meg
Xfa0 a0 clk qa0 qab0 vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tqn} WQP={v5tqp} WQBN={v5tqbn} WQBP={v5tqbp} WCN={v5tcn} WCP={v5tcp}
Xfb0 b0 clk qb0 qbb0 vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tqn} WQP={v5tqp} WQBN={v5tqbn} WQBP={v5tqbp} WCN={v5tcn} WCP={v5tcp}
Xfa1 a1 clk qa1 qab1 vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tqn} WQP={v5tqp} WQBN={v5tqbn} WQBP={v5tqbp} WCN={v5tcn} WCP={v5tcp}
Xfb1 b1 clk qb1 qbb1 vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tqn} WQP={v5tqp} WQBN={v5tqbn} WQBP={v5tqbp} WCN={v5tcn} WCP={v5tcp}
Xfa2 a2 clk qa2 qab2 vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tqn} WQP={v5tqp} WQBN={v5tqbn} WQBP={v5tqbp} WCN={v5tcn} WCP={v5tcp}
Xfb2 b2 clk qb2 qbb2 vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tqn} WQP={v5tqp} WQBN={v5tqbn} WQBP={v5tqbp} WCN={v5tcn} WCP={v5tcp}
Xfa3 a3 clk qa3 qab3 vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tqn} WQP={v5tqp} WQBN={v5tqbn} WQBP={v5tqbp} WCN={v5tcn} WCP={v5tcp}
Xfb3 b3 clk qb3 qbb3 vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tqn} WQP={v5tqp} WQBN={v5tqbn} WQBP={v5tqbp} WCN={v5tcn} WCP={v5tcp}
Xfc0 c0in clk c0 c0b vdd gnd tgms WT1={v5tt1} WM={v5tm} WMP={v5tmp} WT3={v5tt3} WQN={v5tcqn} WQP={v5tcqp} WQBN={v5tcqbn} WQBP={v5tcqbp} WCN={v5tcn} WCP={v5tcp}
Xpx0 qa0 qb0 qbb0 pr0 vdd gnd xor6 WTN={v5ptn} WTP={v5ptp} WIN={v5pin} WIP={v5pip}
Xpi0 pr0 pb0 vdd gnd inv WN={v5pbn} WP={v5pbp}
Xpp0 pb0 p0 vdd gnd inv WN={v5ppn} WP={v5ppp}
Xg0 qa0 qb0 gb0 vdd gnd nand2 WN={v5gn} WP={v5gp}
Xpx1 qa1 qb1 qbb1 pr1 vdd gnd xor6 WTN={v5ptn} WTP={v5ptp} WIN={v5pin} WIP={v5pip}
Xpi1 pr1 pb1 vdd gnd inv WN={v5pbn} WP={v5pbp}
Xpp1 pb1 p1 vdd gnd inv WN={v5ppn} WP={v5ppp}
Xg1 qa1 qb1 gb1 vdd gnd nand2 WN={v5gn} WP={v5gp}
Xpx2 qa2 qb2 qbb2 pr2 vdd gnd xor6 WTN={v5ptn} WTP={v5ptp} WIN={v5pin} WIP={v5pip}
Xpi2 pr2 pb2 vdd gnd inv WN={v5pbn} WP={v5pbp}
Xpp2 pb2 p2 vdd gnd inv WN={v5ppn} WP={v5ppp}
Xg2 qa2 qb2 gb2 vdd gnd nand2 WN={v5gn} WP={v5gp}
Xpx3 qa3 qb3 qbb3 pr3 vdd gnd xor6 WTN={v5ptn} WTP={v5ptp} WIN={v5pin} WIP={v5pip}
Xpi3 pr3 pb3 vdd gnd inv WN={v5pbn} WP={v5pbp}
Xpp3 pb3 p3 vdd gnd inv WN={v5ppn} WP={v5ppp}
Xg3 qa3 qb3 gb3 vdd gnd nand2 WN={v5gn} WP={v5gp}
XG10 gb1 pb1 gb0 g10 vdd gnd oai21 WN={v5on} WPA={v5opa} WPB={v5opb}
XG21 gb2 pb2 gb1 g21 vdd gnd oai21 WN={v5on} WPA={v5opa} WPB={v5opb}
XG32 gb3 pb3 gb2 g32 vdd gnd oai21 WN={v5on} WPA={v5opa} WPB={v5opb}
XP10 pb1 pb0 p10 vdd gnd nor2 WN={v5rn} WP={v5rp}
XP21 pb2 pb1 p21 vdd gnd nor2 WN={v5rn} WP={v5rp}
XP32 pb3 pb2 p32 vdd gnd nor2 WN={v5rn} WP={v5rp}
Xc1 gb0 pb0 c0b c1 vdd gnd oai21 WN={v5c1n} WPA={v5c1pa} WPB={v5c1pb}
Xc2 g10 p10 c0 c2b vdd gnd aoi21 WNA={v5an} WNB={v5anb} WP={v5ap}
Xc3 g21 p21 c1 c3b vdd gnd aoi21 WNA={v5an} WNB={v5anb} WP={v5ap}
Xc4 g32 p32 g10 p32 p10 c0 cout_i vdd gnd aoi321 WN={v5c4n} WP={v5c4p}
Xs0 c0 p0 pb0 sum0 vdd gnd xor6 WTN={v5stn} WTP={v5stp} WIN={v5sin} WIP={v5sip}
Xs1 c1 p1 pb1 sum1 vdd gnd xor6 WTN={v5stn} WTP={v5stp} WIN={v5sin} WIP={v5sip}
Xs2 c2b pb2 p2 sum2 vdd gnd xor6 WTN={v5stn} WTP={v5stp} WIN={v5sin} WIP={v5sip}
Xs3 c3b pb3 p3 sum3 vdd gnd xor6 WTN={v5stn} WTP={v5stp} WIN={v5sin} WIP={v5sip}
Xl0 sum0 lo0 vdd gnd inv_load
Xl1 sum1 lo1 vdd gnd inv_load
Xl2 sum2 lo2 vdd gnd inv_load
Xl3 sum3 lo3 vdd gnd inv_load
Xo0 sum0 clk s0 nqb0 vdd gnd hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
Xo1 sum1 clk s1 nqb1 vdd gnd hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
Xo2 sum2 clk s2 nqb2 vdd gnd hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
Xo3 sum3 clk s3 nqb3 vdd gnd hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
Xoc cout_i clk nqc cout vdd gnd hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
.ends cla4
