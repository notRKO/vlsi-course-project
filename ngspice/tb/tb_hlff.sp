tb_hlff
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
Vclk clk 0 PULSE(0 1.8 1n 30p 30p 970p 2n)
Vd d 0 PWL(0 0 1.5n 0 1.53n 1.8 2.4n 1.8 2.43n 0 2.7n 0 2.73n 1.8 5.5n 1.8 5.53n 0 10n 0)
Xf d clk q qb vdd 0 hlff WDN={v5odn} WDP={v5odp} WCN={v5ocn} WCP={v5ocp} WXP={v5oxp} WYN={v5oyn} WQBN={v5oqbn} WQBP={v5oqbp} WQN={v5oqn} WQP={v5oqp} WIN={v5oin} WIP={v5oip}
XfL d clk qL qbL vdd 0 hlff_o_L
Xa q a1 vdd 0 inv_unit
Xb qL a2 vdd 0 inv_unit

.tran 1p 8n
.meas tran hlff_tcq_rise_sch TRIG v(clk) VAL=0.9 RISE=2 TARG v(q) VAL=0.9 RISE=1 TD=2.9n
.meas tran hlff_tcq_rise_lay TRIG v(clk) VAL=0.9 RISE=2 TARG v(qL) VAL=0.9 RISE=1 TD=2.9n
.meas tran hlff_tcq_fall_sch TRIG v(clk) VAL=0.9 RISE=4 TARG v(q) VAL=0.9 FALL=1 TD=6.9n
.meas tran hlff_tcq_fall_lay TRIG v(clk) VAL=0.9 RISE=4 TARG v(qL) VAL=0.9 FALL=1 TD=6.9n
.control
run
set curplottitle=Rishabh_Kumar-2025102073-Q4-b-HLFF_output_flop
plot v(clk)+10 v(xf.ckd)+8 v(d)+6 v(xf.x)+4 v(q)+2 v(qL) ylimit -0.2 12
.endc
.end
