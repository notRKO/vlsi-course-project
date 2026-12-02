tb_q9_post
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
.include ../top/cla4_post.sp
Vclk clk 0 PULSE(0 1.8 0 3e-11 3e-11 9.7000e-10 2.0000e-09)
Vclke clke 0 PULSE(0 1.8 50p 3e-11 3e-11 1.0000e-09 2.0000e-09)
Va0 a0 0 1.8
Vb0 b0 0 0
Va1 a1 0 1.8
Vb1 b1 0 0
Va2 a2 0 1.8
Vb2 b2 0 0
Va3 a3 0 1.8
Vb3 b3 0 0
Vc0 c0in 0 PWL(0.000000e+00 0 3.000000e-09 0 3.030000e-09 1.8 5.000000e-09 1.8 5.030000e-09 0 7.000000e-09 0 7.030000e-09 1.8 9.000000e-09 1.8 9.030000e-09 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0in clk clke s0 s1 s2 s3 cout c4x vdd 0 cla4_post
Xqs0 s0 qs0_n vdd 0 inv_unit
Xqs1 s1 qs1_n vdd 0 inv_unit
Xqs2 s2 qs2_n vdd 0 inv_unit
Xqs3 s3 qs3_n vdd 0 inv_unit
Xqcout cout qcout_n vdd 0 inv_unit

.tran 1p 8n
.meas tran t0_sum0 WHEN v(xdut.sum0)=0.9 CROSS=LAST FROM=4.000e-09 TO=5.900e-09
.meas tran t0_sum1 WHEN v(xdut.sum1)=0.9 CROSS=LAST FROM=4.000e-09 TO=5.900e-09
.meas tran t0_sum2 WHEN v(xdut.sum2)=0.9 CROSS=LAST FROM=4.000e-09 TO=5.900e-09
.meas tran t0_sum3 WHEN v(xdut.sum3)=0.9 CROSS=LAST FROM=4.000e-09 TO=5.900e-09
.meas tran t0_cout_i WHEN v(xdut.cout_i)=0.9 CROSS=LAST FROM=4.000e-09 TO=5.900e-09
.meas tran t0_c0 WHEN v(xdut.c0)=0.9 CROSS=1 FROM=4.000e-09 TO=5.900e-09
.meas tran t1_sum0 WHEN v(xdut.sum0)=0.9 CROSS=LAST FROM=6.000e-09 TO=7.900e-09
.meas tran t1_sum1 WHEN v(xdut.sum1)=0.9 CROSS=LAST FROM=6.000e-09 TO=7.900e-09
.meas tran t1_sum2 WHEN v(xdut.sum2)=0.9 CROSS=LAST FROM=6.000e-09 TO=7.900e-09
.meas tran t1_sum3 WHEN v(xdut.sum3)=0.9 CROSS=LAST FROM=6.000e-09 TO=7.900e-09
.meas tran t1_cout_i WHEN v(xdut.cout_i)=0.9 CROSS=LAST FROM=6.000e-09 TO=7.900e-09
.meas tran t1_c0 WHEN v(xdut.c0)=0.9 CROSS=1 FROM=6.000e-09 TO=7.900e-09
.meas tran tpd_c0rise_sum0 PARAM='t0_sum0-t0_c0'
.meas tran tpd_c0rise_sum1 PARAM='t0_sum1-t0_c0'
.meas tran tpd_c0rise_sum2 PARAM='t0_sum2-t0_c0'
.meas tran tpd_c0rise_sum3 PARAM='t0_sum3-t0_c0'
.meas tran tpd_c0rise_cout_i PARAM='t0_cout_i-t0_c0'
.meas tran tpd_c0fall_sum0 PARAM='t1_sum0-t1_c0'
.meas tran tpd_c0fall_sum1 PARAM='t1_sum1-t1_c0'
.meas tran tpd_c0fall_sum2 PARAM='t1_sum2-t1_c0'
.meas tran tpd_c0fall_sum3 PARAM='t1_sum3-t1_c0'
.meas tran tpd_c0fall_cout_i PARAM='t1_cout_i-t1_c0'
.control
run
set curplottitle=Rishabh_Kumar-2025102073-Q9-b-worst_vector_post_layout
plot v(xdut.c0)+10 v(xdut.sum0)+8 v(xdut.sum1)+6 v(xdut.sum2)+4 v(xdut.sum3)+2 v(xdut.cout_i) xlimit 3.9n 4.8n ylimit -0.2 12
.endc
.end
