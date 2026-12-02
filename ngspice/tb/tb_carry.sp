tb_carry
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
Vc0 c0 0 PWL(0 0 1n 0 1.03n 1.8 2n 1.8 2.03n 0 6n 0)
Vc0b c0b 0 PWL(0 1.8 1n 1.8 1.03n 0 2n 0 2.03n 1.8 6n 1.8)
Vlo lo 0 0
Vhi hi 0 1.8
Xc1 hi lo c0b c1 vdd 0 oai21 WN={v5c1n} WPA={v5c1pa} WPB={v5c1pb}
Xc2 lo hi c0 c2b vdd 0 aoi21 WNA={v5an} WNB={v5anb} WP={v5ap}
Xc4 lo hi lo hi hi c0 c4b vdd 0 aoi321 WN={v5c4n} WP={v5c4p}
Xc1L hi lo c0b c1L vdd 0 oai21_c1_L
Xc2L lo hi c0 c2bL vdd 0 aoi21_c_L
Xc4L lo hi lo hi hi c0 c4bL vdd 0 aoi321_c4_L
Cc1 c1 0 15f
Cc2 c2b 0 15f
Cc4 c4b 0 15f
Cc1L c1L 0 15f
Cc2L c2bL 0 15f
Cc4L c4bL 0 15f

.tran 1p 3n
.meas tran c1_sch TRIG v(c0) VAL=0.9 RISE=1 TARG v(c1) VAL=0.9 RISE=1
.meas tran c1_lay TRIG v(c0) VAL=0.9 RISE=1 TARG v(c1L) VAL=0.9 RISE=1
.meas tran c2b_sch TRIG v(c0) VAL=0.9 RISE=1 TARG v(c2b) VAL=0.9 FALL=1
.meas tran c2b_lay TRIG v(c0) VAL=0.9 RISE=1 TARG v(c2bL) VAL=0.9 FALL=1
.meas tran c4b_sch TRIG v(c0) VAL=0.9 RISE=1 TARG v(c4b) VAL=0.9 FALL=1
.meas tran c4b_lay TRIG v(c0) VAL=0.9 RISE=1 TARG v(c4bL) VAL=0.9 FALL=1
.control
run
set curplottitle=Rishabh_Kumar-2025102073-Q3-c-carry_cells
plot v(c0)+12 v(c1)+10 v(c1L)+8 v(c2b)+6 v(c2bL)+4 v(c4b)+2 v(c4bL) ylimit -0.2 14
.endc
.end
