tb_group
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
Vgb1 gb1 0 PWL(0 1.8)
Vpb1 pb1 0 PWL(0 1.8 1n 1.8 1.03n 0 6n 0)
Vgb0 gb0 0 PWL(0 1.8 2n 1.8 2.03n 0 3n 0 3.03n 1.8 6n 1.8)
Vpb0 pb0 0 PWL(0 1.8 1.5n 1.8 1.53n 0 2.5n 0 2.53n 1.8 6n 1.8)
XG gb1 pb1 gb0 g10 vdd 0 oai21 WN={v5on} WPA={v5opa} WPB={v5opb}
XP pb1 pb0 p10 vdd 0 nor2 WN={v5rn} WP={v5rp}
XGL gb1 pb1 gb0 g10L vdd 0 oai21_g_L
XPL pb1 pb0 p10L vdd 0 nor2_p_L
Cg g10 0 15f
Cp p10 0 15f
CgL g10L 0 15f
CpL p10L 0 15f

.tran 1p 4n
.meas tran g10_sch TRIG v(gb0) VAL=0.9 FALL=1 TARG v(g10) VAL=0.9 RISE=1
.meas tran g10_lay TRIG v(gb0) VAL=0.9 FALL=1 TARG v(g10L) VAL=0.9 RISE=1
.meas tran p10_sch TRIG v(pb0) VAL=0.9 FALL=1 TARG v(p10) VAL=0.9 RISE=1
.meas tran p10_lay TRIG v(pb0) VAL=0.9 FALL=1 TARG v(p10L) VAL=0.9 RISE=1
.control
run
set curplottitle=Rishabh_Kumar-2025102073-Q3-b-group_G_P
plot v(pb1)+12 v(pb0)+10 v(gb0)+8 v(g10)+6 v(g10L)+4 v(p10)+2 v(p10L) ylimit -0.2 14
.endc
.end
