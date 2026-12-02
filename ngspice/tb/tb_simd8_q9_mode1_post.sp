tb_simd8_q9_mode1_post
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
.include ../top/simd8_post.sp
Vclk clk 0 PULSE(0 1.8 0 3e-11 3e-11 1.4700e-09 3.0000e-09)
Vmode mode 0 1.8
Va0 a0 0 1.8
Vb0 b0 0 0
Va1 a1 0 1.8
Vb1 b1 0 0
Va2 a2 0 1.8
Vb2 b2 0 0
Va3 a3 0 1.8
Vb3 b3 0 0
Va4 a4 0 1.8
Vb4 b4 0 0
Va5 a5 0 1.8
Vb5 b5 0 0
Va6 a6 0 1.8
Vb6 b6 0 0
Va7 a7 0 1.8
Vb7 b7 0 0
Vc0 c0in 0 PWL(0.000000e+00 0 4.500000e-09 0 4.530000e-09 1.8 7.500000e-09 1.8 7.530000e-09 0 1.050000e-08 0 1.053000e-08 1.8 1.350000e-08 1.8 1.353000e-08 0)
Xdut a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 c0in mode clk s0 s1 s2 s3 s4 s5 s6 s7 cout cout0 vdd 0 simd8_post
Xqs0 s0 qs0_n vdd 0 inv_unit
Xqs1 s1 qs1_n vdd 0 inv_unit
Xqs2 s2 qs2_n vdd 0 inv_unit
Xqs3 s3 qs3_n vdd 0 inv_unit
Xqs4 s4 qs4_n vdd 0 inv_unit
Xqs5 s5 qs5_n vdd 0 inv_unit
Xqs6 s6 qs6_n vdd 0 inv_unit
Xqs7 s7 qs7_n vdd 0 inv_unit
Xqcout cout qcout_n vdd 0 inv_unit
Xqcout0 cout0 qcout0_n vdd 0 inv_unit

.tran 1p 12n
.meas tran t0_c0 WHEN v(xdut.c0)=0.9 CROSS=1 FROM=6.000e-09 TO=8.900e-09
.meas tran t0_sum3 WHEN v(xdut.sum3)=0.9 CROSS=LAST FROM=6.000e-09 TO=8.900e-09
.meas tran t0_sum7 WHEN v(xdut.sum7)=0.9 CROSS=LAST FROM=6.000e-09 TO=8.900e-09
.meas tran t1_c0 WHEN v(xdut.c0)=0.9 CROSS=1 FROM=9.000e-09 TO=1.190e-08
.meas tran t1_sum3 WHEN v(xdut.sum3)=0.9 CROSS=LAST FROM=9.000e-09 TO=1.190e-08
.meas tran t1_sum7 WHEN v(xdut.sum7)=0.9 CROSS=LAST FROM=9.000e-09 TO=1.190e-08
.meas tran tpd_c0rise_sum3 PARAM='t0_sum3-t0_c0'
.meas tran tpd_c0rise_sum7 PARAM='t0_sum7-t0_c0'
.meas tran tpd_c0fall_sum3 PARAM='t1_sum3-t1_c0'
.meas tran tpd_c0fall_sum7 PARAM='t1_sum7-t1_c0'
.control
run
set curplottitle=Rishabh_Kumar-2025102073-QII3-c-SIMD8_mode1_post_layout_c0_to_S3
plot v(xdut.c0)+8 v(xdut.sum3)+6 v(xdut.c4b)+4 v(xdut.cin1)+2 v(xdut.sum7) xlimit 8.9n 10.6n ylimit -0.2 10
.endc
.end
