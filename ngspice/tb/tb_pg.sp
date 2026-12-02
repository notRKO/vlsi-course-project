tb_pg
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
Va a 0 PWL(0 0 2n 0 2.03n 1.8 6n 1.8)
Vb b 0 PWL(0 0 1n 0 1.03n 1.8 2n 1.8 2.03n 0 3n 0 3.03n 1.8 6n 1.8)
Vbb bb 0 PWL(0 1.8 1n 1.8 1.03n 0 2n 0 2.03n 1.8 3n 1.8 3.03n 0 6n 0)
Xpx a b bb pr vdd 0 xor6 WTN={v5ptn} WTP={v5ptp} WIN={v5pin} WIP={v5pip}
Xpi pr pb vdd 0 inv WN={v5pbn} WP={v5pbp}
Xpp pb p vdd 0 inv WN={v5ppn} WP={v5ppp}
Xg a b gb vdd 0 nand2 WN={v5gn} WP={v5gp}
XL a b bb pbL pL gbL vdd 0 pg_L
Cpb pb 0 20f
Cp p 0 10f
Cgb gb 0 15f
CpbL pbL 0 20f
CpL pL 0 10f
CgbL gbL 0 15f

.tran 1p 4n
.meas tran pg_b_p_sch TRIG v(b) VAL=0.9 RISE=1 TARG v(p) VAL=0.9 RISE=1
.meas tran pg_b_p_lay TRIG v(b) VAL=0.9 RISE=1 TARG v(pL) VAL=0.9 RISE=1
.meas tran pg_b_gb_sch TRIG v(b) VAL=0.9 RISE=2 TARG v(gb) VAL=0.9 FALL=1
.meas tran pg_b_gb_lay TRIG v(b) VAL=0.9 RISE=2 TARG v(gbL) VAL=0.9 FALL=1
.control
run
set curplottitle=Rishabh_Kumar-2025102073-Q3-a-PG_cell
plot v(a)+8 v(b)+6 v(gb)+4 v(pb)+2 v(p) ylimit -0.2 10
.endc
.end
