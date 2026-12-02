tb_gate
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
Vc4b c4b 0 PWL(0 1.8 0.5n 1.8 0.53n 0 1.5n 0 1.53n 1.8 2.5n 1.8 2.53n 0 3.5n 0 3.53n 1.8 6n 1.8)
Vmode mode 0 PWL(0 0 2n 0 2.03n 1.8 6n 1.8)
Xg c4b mode cin1 vdd 0 nor2 WN=10 WP=38
Xmi mode modeb vdd 0 inv WN=4 WP=8
XTn c4b modeb cin1b 0 NM W=7
XTp c4b mode cin1b vdd PM W=7
XPu cin1b modeb vdd vdd PM W=5
XL c4b mode cin1L cin1bL vdd 0 cgate_L
C1 cin1 0 25f
C2 cin1b 0 15f
C3 cin1L 0 25f
C4 cin1bL 0 15f

.tran 1p 4n
.meas tran gate_c4b_cin1_sch TRIG v(c4b) VAL=0.9 FALL=1 TARG v(cin1) VAL=0.9 RISE=1
.meas tran gate_c4b_cin1_lay TRIG v(c4b) VAL=0.9 FALL=1 TARG v(cin1L) VAL=0.9 RISE=1
.control
run
set curplottitle=Rishabh_Kumar-2025102073-QII2-a-carry_gating_cell
plot v(mode)+10 v(c4b)+8 v(cin1)+6 v(cin1L)+4 v(cin1b)+2 v(cin1bL) ylimit -0.2 12
.endc
.end
