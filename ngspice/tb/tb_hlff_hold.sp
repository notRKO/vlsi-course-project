tb_hlff_hold
.include ../lib/params.sp
.include ../cells/basic.sp
.include ../cells/static.sp
.include ../cells/cla_gates.sp
.include ../cells/tgms.sp
.include ../cells/hlff.sp
.include ../cells/layout_cells.sp
.include ../lib/sizes.sp
VDD vdd 0 {supply}
.options method=gear reltol=1e-4
Vclk clk 0 PWL(0 0 0.2n 0 0.23n 1.8 0.45n 1.8 0.48n 0 0.985n 0 1.015n 1.8 2n 1.8)
Vd0 d0 0 PWL(0 0 0.5n 0 0.53n 1.8 1.1850e-09 1.8 1.2150e-09 0 3n 0)
Xf0 d0 clk q0 qb0 vdd 0 hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
Xl0 q0 l0 vdd 0 inv_unit
Vd1 d1 0 PWL(0 0 0.5n 0 0.53n 1.8 1.0900e-09 1.8 1.1200e-09 0 3n 0)
Xf1 d1 clk q1 qb1 vdd 0 hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
Xl1 q1 l1 vdd 0 inv_unit
Vd2 d2 0 PWL(0 0 0.5n 0 0.53n 1.8 1.0450e-09 1.8 1.0750e-09 0 3n 0)
Xf2 d2 clk q2 qb2 vdd 0 hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
Xl2 q2 l2 vdd 0 inv_unit

.tran 1p 1.8n

.control
run
set curplottitle=Rishabh_Kumar-2025102073-Q4-f-HLFF_hold_200_105_60ps
plot v(clk)+12 v(d0)+10 v(q0)+8 v(d1)+6 v(q1)+4 v(d2)+2 v(q2) xlimit 0.5n 1.5n ylimit -0.2 14
.endc
.end
