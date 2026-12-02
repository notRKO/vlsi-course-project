tb_sum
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
Vp p 0 PWL(0 0 2n 0 2.03n 1.8 6n 1.8)
Vpb pb 0 PWL(0 1.8 2n 1.8 2.03n 0 6n 0)
Vc c 0 PWL(0 0 0.5n 0 0.53n 1.8 1.5n 1.8 1.53n 0 2.5n 0 2.53n 1.8 3.5n 1.8 3.53n 0 6n 0)
Xs c p pb s vdd 0 xor6 WTN={v5stn} WTP={v5stp} WIN={v5sin} WIP={v5sip}
Xl s lo vdd 0 inv_load
XsL c p pb sL vdd 0 xor_s_L
XlL sL loL vdd 0 inv_load_L

.tran 1p 4n
.meas tran sum_c_s_rise_sch TRIG v(c) VAL=0.9 RISE=1 TARG v(s) VAL=0.9 RISE=1
.meas tran sum_c_s_rise_lay TRIG v(c) VAL=0.9 RISE=1 TARG v(sL) VAL=0.9 RISE=1
.meas tran sum_c_s_fall_sch TRIG v(c) VAL=0.9 RISE=2 TARG v(s) VAL=0.9 FALL=2
.meas tran sum_c_s_fall_lay TRIG v(c) VAL=0.9 RISE=2 TARG v(sL) VAL=0.9 FALL=2
.control
run
set curplottitle=Rishabh_Kumar-2025102073-Q3-d-sum_cell
plot v(p)+8 v(c)+6 v(s)+4 v(sL)+2 v(lo) ylimit -0.2 10
.endc
.end
