* leaf cells extracted from the take-2 MAGIC layout (layout/mag_t2k60), names <cell>_L
* pg_L: extracted from layout/mag_t2k60/pg.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt pg_L a b bb pb p gb vdd gnd
M0 a_76_8h b gnd gnd CMOSN W=9e-07 L=1.8e-07 AD=6.48e-13 AS=1.183e-12 PD=3.24e-06 PS=6.3e-06
M1 vdd a_36_8h pb vdd CMOSP W=2.61e-06 L=1.8e-07 AD=2.219e-12 AS=1.409e-12 PD=9.9e-06 PS=6.3e-06
M2 vdd a gb vdd CMOSP W=9e-07 L=1.8e-07 AD=0 AS=6.48e-13 PD=0 PS=3.24e-06
M3 gb a a_76_8h gnd CMOSN W=9e-07 L=1.8e-07 AD=4.86e-13 AS=0 PD=2.88e-06 PS=0
M4 gnd pb p gnd CMOSN W=6.3e-07 L=1.8e-07 AD=0 AS=3.402e-13 PD=0 PS=2.34e-06
M5 a_36_8h bb a gnd CMOSN W=5.4e-07 L=1.8e-07 AD=3.564e-13 AS=2.916e-13 PD=2.52e-06 PS=2.16e-06
M6 a_36_8h b a vdd CMOSP W=5.4e-07 L=1.8e-07 AD=6.804e-13 AS=2.916e-13 PD=3.6e-06 PS=2.16e-06
M7 gb b vdd vdd CMOSP W=9e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M8 bb a a_36_8h gnd CMOSN W=3.6e-07 L=1.8e-07 AD=1.944e-13 AS=0 PD=1.8e-06 PS=0
M9 gnd a_36_8h pb gnd CMOSN W=1.26e-06 L=1.8e-07 AD=0 AS=6.804e-13 PD=0 PS=3.6e-06
M10 p pb vdd vdd CMOSP W=9e-07 L=1.8e-07 AD=4.86e-13 AS=0 PD=2.88e-06 PS=0
M11 b a a_36_8h vdd CMOSP W=1.08e-06 L=1.8e-07 AD=5.832e-13 AS=0 PD=3.24e-06 PS=0
C0 a a_36_8h 0.58f
C1 b a_36_8h 0.81f
C2 a_36_8h bb 0.21f
C3 p vdd 0.44f
C4 gnd gb 0.04f
C5 a gnd 0.04f
C6 vdd pb 0.53f
C7 p gb 0.35f
C8 gnd bb 0.04f
C9 gb pb 0.09f
C10 a pb 0.27f
C11 a_36_8h gnd 0.04f
C12 b pb 0.34f
C13 bb pb 0.11f
C14 a_36_8h pb 0.49f
C15 vdd gb 0.50f
C16 a vdd 0.92f
C17 p gnd 0.09f
C18 b vdd 0.88f
C19 a gb 0.17f
C20 gnd pb 0.11f
C21 b a 0.22f
C22 a_36_8h vdd 0.29f
C23 p pb 0.17f
C24 a bb 0.45f
C25 bb gnd 1.43f
C26 p gnd 0.97f
C27 gb gnd 0.99f
C28 pb gnd 0.01f
C29 a_36_8h gnd 0.01f
C30 a gnd 0.01f
C31 b gnd 0.98f
C32 vdd gnd 7.85f
.ends pg_L

* tgms_d_L: extracted from layout/mag_t2k60/tgms_d.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt tgms_d_L d clk q qb vdd gnd
M0 a_53_98h clk gnd gnd CMOSN W=6.3e-07 L=1.8e-07 AD=3.402e-13 AS=2.657e-12 PD=2.34e-06 PS=1.404e-05
M1 vdd a_33_68h q vdd CMOSP W=2.07e-06 L=1.8e-07 AD=3.467e-12 AS=1.118e-12 PD=1.638e-05 PS=5.22e-06
M2 a_43_78h clk d vdd CMOSP W=5.4e-07 L=1.8e-07 AD=3.564e-13 AS=2.916e-13 PD=2.52e-06 PS=2.16e-06
M3 qb a_63_68h gnd gnd CMOSN W=1.08e-06 L=1.8e-07 AD=5.832e-13 AS=0 PD=3.24e-06 PS=0
M4 vdd clk a_53_98h vdd CMOSP W=9e-07 L=1.8e-07 AD=0 AS=4.86e-13 PD=0 PS=2.88e-06
M5 a_88_8h a_53_98h a_43_78h vdd CMOSP W=3.6e-07 L=1.8e-07 AD=1.571e-12 AS=0 PD=8.1e-06 PS=0
M6 a_63_68h a_53_98h a_88_8h vdd CMOSP W=1.26e-06 L=1.8e-07 AD=7.452e-13 AS=0 PD=3.96e-06 PS=0
M7 a_88_8h a_46_8h vdd vdd CMOSP W=1.53e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M8 a_63_68h a_33_68h gnd gnd CMOSN W=3.6e-07 L=1.8e-07 AD=7.452e-13 AS=0 PD=3.96e-06 PS=0
M9 gnd a_33_68h q gnd CMOSN W=1.53e-06 L=1.8e-07 AD=0 AS=8.262e-13 PD=0 PS=4.14e-06
M10 gnd a_46_8h a_88_8h gnd CMOSN W=1.08e-06 L=1.8e-07 AD=0 AS=1.328e-12 PD=0 PS=7.2e-06
M11 a_88_8h clk a_63_68h gnd CMOSN W=1.26e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M12 a_46_8h a_43_78h gnd gnd CMOSN W=1.08e-06 L=1.8e-07 AD=8.748e-13 AS=0 PD=3.96e-06 PS=0
M13 a_33_68h a_53_98h a_46_8h vdd CMOSP W=1.26e-06 L=1.8e-07 AD=7.452e-13 AS=1.053e-12 PD=3.96e-06 PS=4.5e-06
M14 qb a_63_68h vdd vdd CMOSP W=1.53e-06 L=1.8e-07 AD=8.262e-13 AS=0 PD=4.14e-06 PS=0
M15 a_43_78h clk a_88_8h gnd CMOSN W=3.6e-07 L=1.8e-07 AD=3.564e-13 AS=0 PD=2.52e-06 PS=0
M16 vdd a_33_68h a_63_68h vdd CMOSP W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M17 a_33_68h clk a_46_8h gnd CMOSN W=1.26e-06 L=1.8e-07 AD=7.452e-13 AS=0 PD=3.96e-06 PS=0
M18 a_46_8h a_43_78h vdd vdd CMOSP W=1.53e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M19 d a_53_98h a_43_78h gnd CMOSN W=5.4e-07 L=1.8e-07 AD=2.916e-13 AS=0 PD=2.16e-06 PS=0
M20 gnd a_63_68h a_33_68h gnd CMOSN W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M21 vdd a_63_68h a_33_68h vdd CMOSP W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
C0 a_33_68h a_46_8h 0.68f
C1 a_43_78h clk 0.33f
C2 vdd q 0.40f
C3 a_63_68h d 0.10f
C4 vdd a_33_68h 1.20f
C5 a_88_8h d 0.27f
C6 a_33_68h q 0.10f
C7 a_63_68h a_46_8h 0.09f
C8 a_88_8h a_46_8h 0.11f
C9 d clk 0.00f
C10 clk a_46_8h 0.37f
C11 vdd a_63_68h 1.02f
C12 vdd a_88_8h 0.54f
C13 a_53_98h gnd 0.10f
C14 vdd clk 0.48f
C15 a_63_68h a_33_68h 0.35f
C16 a_53_98h a_43_78h 0.31f
C17 a_33_68h a_88_8h 0.32f
C18 a_33_68h clk 0.35f
C19 gnd qb 0.12f
C20 a_43_78h gnd 0.04f
C21 a_63_68h a_88_8h 0.45f
C22 a_53_98h d 0.10f
C23 a_63_68h clk 0.42f
C24 a_53_98h a_46_8h 0.24f
C25 a_88_8h clk 0.27f
C26 vdd a_53_98h 1.05f
C27 gnd d 0.13f
C28 gnd a_46_8h 0.12f
C29 a_43_78h d 0.41f
C30 a_53_98h a_33_68h 0.24f
C31 a_43_78h a_46_8h 0.24f
C32 vdd qb 0.44f
C33 q gnd 0.12f
C34 vdd a_43_78h 0.57f
C35 a_53_98h a_63_68h 0.12f
C36 a_33_68h gnd 0.07f
C37 a_53_98h a_88_8h 0.26f
C38 a_53_98h clk 0.43f
C39 a_33_68h a_43_78h 0.18f
C40 vdd d 0.58f
C41 a_63_68h gnd 0.07f
C42 gnd a_88_8h 0.11f
C43 vdd a_46_8h 0.50f
C44 a_63_68h qb 0.19f
C45 a_63_68h a_43_78h 0.29f
C46 a_33_68h d 0.10f
C47 a_43_78h a_88_8h 0.59f
C48 qb gnd 0.99f
C49 d gnd 1.00f
C50 a_88_8h gnd 1.10f
C51 q gnd 0.33f
C52 a_46_8h gnd 0.28f
C53 clk gnd 0.23f
C54 a_63_68h gnd 2.57f
C55 a_53_98h gnd 2.00f
C56 a_43_78h gnd 1.84f
C57 a_33_68h gnd 1.94f
C58 vdd gnd 10.86f
.ends tgms_d_L

* tgms_c_L: extracted from layout/mag_t2k60/tgms_c.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt tgms_c_L d clk q qb vdd gnd
M0 a_46_148h clk a_28_135h gnd CMOSN W=1.26e-06 L=1.8e-07 AD=7.452e-13 AS=1.328e-12 PD=3.96e-06 PS=7.2e-06
M1 vdd a_33_68h a_28_135h vdd CMOSP W=1.53e-06 L=1.8e-07 AD=4.309e-12 AS=1.571e-12 PD=1.962e-05 PS=8.1e-06
M2 vdd a_43_98h q vdd CMOSP W=1.62e-06 L=1.8e-07 AD=0 AS=1.166e-12 PD=0 PS=4.68e-06
M3 qb a_46_148h gnd gnd CMOSN W=1.08e-06 L=1.8e-07 AD=5.832e-13 AS=2.705e-12 PD=3.24e-06 PS=1.422e-05
M4 a_43_98h a_53_68h a_33_68h vdd CMOSP W=1.26e-06 L=1.8e-07 AD=7.452e-13 AS=1.053e-12 PD=3.96e-06 PS=4.5e-06
M5 gnd a_43_98h a_46_148h gnd CMOSN W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M6 d clk a_56_8h vdd CMOSP W=5.4e-07 L=1.8e-07 AD=2.916e-13 AS=3.564e-13 PD=2.16e-06 PS=2.52e-06
M7 a_28_135h a_33_68h gnd gnd CMOSN W=1.08e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M8 q a_43_98h vdd vdd CMOSP W=1.62e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M9 a_53_68h clk gnd gnd CMOSN W=6.3e-07 L=1.8e-07 AD=3.402e-13 AS=0 PD=2.34e-06 PS=0
M10 gnd a_43_98h q gnd CMOSN W=1.62e-06 L=1.8e-07 AD=0 AS=8.748e-13 PD=0 PS=4.32e-06
M11 a_33_68h a_56_8h vdd vdd CMOSP W=1.53e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M12 a_46_148h a_43_98h vdd vdd CMOSP W=3.6e-07 L=1.8e-07 AD=7.452e-13 AS=0 PD=3.96e-06 PS=0
M13 a_28_135h a_53_68h a_46_148h vdd CMOSP W=1.26e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M14 a_43_98h a_46_148h gnd gnd CMOSN W=3.6e-07 L=1.8e-07 AD=7.452e-13 AS=0 PD=3.96e-06 PS=0
M15 vdd a_46_148h a_43_98h vdd CMOSP W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M16 a_56_8h a_53_68h d gnd CMOSN W=5.4e-07 L=1.8e-07 AD=3.564e-13 AS=2.916e-13 PD=2.52e-06 PS=2.16e-06
M17 a_33_68h clk a_43_98h gnd CMOSN W=1.26e-06 L=1.8e-07 AD=8.748e-13 AS=0 PD=3.96e-06 PS=0
M18 a_28_135h clk a_56_8h gnd CMOSN W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M19 vdd clk a_53_68h vdd CMOSP W=9e-07 L=1.8e-07 AD=0 AS=4.86e-13 PD=0 PS=2.88e-06
M20 a_56_8h a_53_68h a_28_135h vdd CMOSP W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M21 qb a_46_148h vdd vdd CMOSP W=2.16e-06 L=1.8e-07 AD=1.166e-12 AS=0 PD=5.4e-06 PS=0
M22 gnd a_56_8h a_33_68h gnd CMOSN W=1.08e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
C0 a_33_68h a_46_148h 0.27f
C1 a_56_8h q 0.20f
C2 d gnd 0.04f
C3 a_43_98h vdd 0.97f
C4 a_53_68h gnd 0.07f
C5 clk a_43_98h 0.59f
C6 a_33_68h d 0.16f
C7 a_33_68h a_53_68h 0.35f
C8 a_56_8h vdd 0.76f
C9 vdd qb 0.31f
C10 clk a_56_8h 0.07f
C11 a_33_68h gnd 0.12f
C12 a_43_98h a_46_148h 0.48f
C13 vdd a_28_135h 0.53f
C14 clk a_28_135h 0.08f
C15 a_56_8h a_46_148h 0.37f
C16 qb a_46_148h 0.19f
C17 a_43_98h d 0.09f
C18 a_43_98h a_53_68h 0.67f
C19 q vdd 0.50f
C20 a_56_8h d 0.36f
C21 clk q 0.18f
C22 a_46_148h a_28_135h 0.40f
C23 a_56_8h a_53_68h 0.27f
C24 a_43_98h gnd 0.12f
C25 a_33_68h a_43_98h 0.40f
C26 clk vdd 0.48f
C27 a_56_8h gnd 0.04f
C28 qb gnd 0.12f
C29 d a_28_135h 0.23f
C30 q a_46_148h 0.13f
C31 a_53_68h a_28_135h 0.15f
C32 a_33_68h a_56_8h 0.52f
C33 vdd a_46_148h 0.85f
C34 gnd a_28_135h 0.16f
C35 clk a_46_148h 0.27f
C36 a_53_68h q 0.37f
C37 a_33_68h a_28_135h 0.20f
C38 d vdd 0.44f
C39 q gnd 0.07f
C40 a_53_68h vdd 1.09f
C41 clk d 0.11f
C42 clk a_53_68h 0.26f
C43 a_56_8h a_43_98h 0.34f
C44 a_33_68h q 0.16f
C45 a_56_8h qb 0.08f
C46 a_33_68h vdd 0.71f
C47 d a_46_148h 0.10f
C48 a_53_68h a_46_148h 0.25f
C49 a_43_98h a_28_135h 0.08f
C50 a_33_68h clk 0.13f
C51 a_56_8h a_28_135h 0.38f
C52 gnd a_46_148h 0.07f
C53 a_43_98h q 0.36f
C54 a_53_68h d 0.35f
C55 qb gnd 0.87f
C56 q gnd 0.82f
C57 d gnd 0.38f
C58 a_28_135h gnd 1.10f
C59 a_46_148h gnd 2.36f
C60 a_56_8h gnd 0.21f
C61 clk gnd 0.28f
C62 a_53_68h gnd 2.30f
C63 a_43_98h gnd 1.82f
C64 a_33_68h gnd 1.54f
C65 vdd gnd 10.86f
.ends tgms_c_L

* oai21_g_L: extracted from layout/mag_t2k60/oai21_g.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt oai21_g_L a b c y vdd gnd
M0 a_46_125h b y vdd CMOSP W=2.43e-06 L=1.8e-07 AD=1.75e-12 AS=1.474e-12 PD=6.3e-06 PS=6.3e-06
M1 a_36_8h a y gnd CMOSN W=9e-07 L=1.8e-07 AD=1.134e-12 AS=4.86e-13 PD=6.12e-06 PS=2.88e-06
M2 gnd b a_36_8h gnd CMOSN W=9e-07 L=1.8e-07 AD=6.48e-13 AS=0 PD=3.24e-06 PS=0
M3 y a vdd vdd CMOSP W=9e-07 L=1.8e-07 AD=0 AS=1.798e-12 PD=0 PS=8.82e-06
M4 a_36_8h c gnd gnd CMOSN W=9e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M5 vdd c a_46_125h vdd CMOSP W=2.43e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
C0 b c 0.03f
C1 a vdd 0.23f
C2 b a 0.03f
C3 gnd a_36_8h 0.22f
C4 y a 0.08f
C5 y gnd 0.04f
C6 b a_36_8h 0.08f
C7 b vdd 0.13f
C8 y a_36_8h 0.11f
C9 y vdd 0.44f
C10 c a_36_8h 0.08f
C11 vdd c 0.13f
C12 a_36_8h gnd 0.14f
C13 y gnd 0.75f
C14 c gnd 0.43f
C15 b gnd 0.43f
C16 a gnd 0.44f
C17 vdd gnd 4.84f
.ends oai21_g_L

* nor2_p_L: extracted from layout/mag_t2k60/nor2_p.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt nor2_p_L a b y vdd gnd
M0 y b gnd gnd CMOSN W=4.5e-07 L=1.8e-07 AD=3.24e-13 AS=4.86e-13 PD=2.34e-06 PS=3.96e-06
M1 vdd a a_36_133h vdd CMOSP W=1.71e-06 L=1.8e-07 AD=9.234e-13 AS=1.231e-12 PD=4.5e-06 PS=4.86e-06
M2 gnd a y gnd CMOSN W=4.5e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M3 a_36_133h b y vdd CMOSP W=1.71e-06 L=1.8e-07 AD=0 AS=9.234e-13 PD=0 PS=4.5e-06
C0 vdd a 0.18f
C1 vdd y 0.37f
C2 b a 0.03f
C3 b y 0.08f
C4 y gnd 0.14f
C5 vdd b 0.18f
C6 y gnd 1.07f
C7 a gnd 0.45f
C8 b gnd 0.47f
C9 vdd gnd 4.23f
.ends nor2_p_L

* oai21_c1_L: extracted from layout/mag_t2k60/oai21_c1.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt oai21_c1_L a b c y vdd gnd
M0 a_46_128h b y vdd CMOSP W=2.16e-06 L=1.8e-07 AD=1.555e-12 AS=1.361e-12 PD=5.76e-06 PS=5.76e-06
M1 y a vdd vdd CMOSP W=1.08e-06 L=1.8e-07 AD=0 AS=1.75e-12 PD=0 PS=8.64e-06
M2 a_36_8h a y gnd CMOSN W=1.08e-06 L=1.8e-07 AD=1.361e-12 AS=5.832e-13 PD=6.84e-06 PS=3.24e-06
M3 gnd b a_36_8h gnd CMOSN W=1.08e-06 L=1.8e-07 AD=7.776e-13 AS=0 PD=3.6e-06 PS=0
M4 a_36_8h c gnd gnd CMOSN W=1.08e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M5 vdd c a_46_128h vdd CMOSP W=2.16e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
C0 a_36_8h c 0.08f
C1 y vdd 0.48f
C2 b vdd 0.15f
C3 a_36_8h gnd 0.25f
C4 a_36_8h y 0.17f
C5 a_36_8h b 0.08f
C6 a y 0.08f
C7 c b 0.03f
C8 b a 0.03f
C9 y gnd 0.04f
C10 c vdd 0.15f
C11 a vdd 0.22f
C12 a_36_8h gnd 0.13f
C13 y gnd 0.67f
C14 c gnd 0.42f
C15 b gnd 0.42f
C16 a gnd 0.43f
C17 vdd gnd 4.84f
.ends oai21_c1_L

* aoi21_c_L: extracted from layout/mag_t2k60/aoi21_c.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt aoi21_c_L a b c y vdd gnd
M0 y a gnd gnd CMOSN W=6.3e-07 L=1.8e-07 AD=7.938e-13 AS=1.021e-12 PD=3.96e-06 PS=5.94e-06
M1 a_36_132h c vdd vdd CMOSP W=1.8e-06 L=1.8e-07 AD=2.268e-12 AS=1.296e-12 PD=9.72e-06 PS=5.04e-06
M2 a_46_8h b y gnd CMOSN W=1.26e-06 L=1.8e-07 AD=9.072e-13 AS=0 PD=3.96e-06 PS=0
M3 gnd c a_46_8h gnd CMOSN W=1.26e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M4 vdd b a_36_132h vdd CMOSP W=1.8e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M5 a_36_132h a y vdd CMOSP W=1.8e-06 L=1.8e-07 AD=0 AS=9.72e-13 PD=0 PS=4.68e-06
C0 y a_36_132h 0.24f
C1 b a_36_132h 0.08f
C2 y vdd 0.29f
C3 b vdd 0.17f
C4 vdd a_36_132h 0.52f
C5 gnd y 0.14f
C6 a y 0.08f
C7 c b 0.03f
C8 c a_36_132h 0.08f
C9 b a 0.03f
C10 c vdd 0.17f
C11 a vdd 0.17f
C12 a_36_132h gnd 0.00f
C13 y gnd 1.05f
C14 c gnd 0.41f
C15 b gnd 0.41f
C16 a gnd 0.46f
C17 vdd gnd 4.84f
.ends aoi21_c_L

* aoi321_c4_L: extracted from layout/mag_t2k60/aoi321_c4.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt aoi321_c4_L a b c d e f y vdd gnd
M0 y d a_66_8h gnd CMOSN W=1.62e-06 L=1.8e-07 AD=1.361e-12 AS=1.166e-12 PD=6.84e-06 PS=4.68e-06
M1 a_76_122h a y vdd CMOSP W=2.7e-06 L=1.8e-07 AD=3.402e-12 AS=1.458e-12 PD=1.332e-05 PS=6.48e-06
M2 a_86_8h b y gnd CMOSN W=1.08e-06 L=1.8e-07 AD=7.776e-13 AS=0 PD=3.6e-06 PS=0
M3 vdd e a_28_122h vdd CMOSP W=2.7e-06 L=1.8e-07 AD=3.402e-12 AS=5.346e-12 PD=1.332e-05 PS=2.016e-05
M4 gnd c a_86_8h gnd CMOSN W=1.08e-06 L=1.8e-07 AD=1.555e-12 AS=0 PD=7.92e-06 PS=0
M5 a_76_122h c a_28_122h vdd CMOSP W=2.7e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M6 gnd a y gnd CMOSN W=5.4e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M7 a_56_8h f gnd gnd CMOSN W=1.62e-06 L=1.8e-07 AD=1.166e-12 AS=0 PD=4.68e-06 PS=0
M8 vdd f a_28_122h vdd CMOSP W=2.7e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M9 a_28_122h b a_76_122h vdd CMOSP W=2.7e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M10 a_66_8h e a_56_8h gnd CMOSN W=1.62e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M11 a_28_122h d vdd vdd CMOSP W=2.7e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
C0 a_66_8h y 0.03f
C1 a_56_8h d 0.01f
C2 a a_28_122h 0.37f
C3 a f 0.15f
C4 a_76_122h c 0.01f
C5 a_76_122h a 0.05f
C6 a y 0.21f
C7 a_28_122h f 0.08f
C8 a e 0.21f
C9 a_76_122h a_28_122h 0.70f
C10 a_28_122h y 0.11f
C11 y f 0.08f
C12 a_28_122h e 0.15f
C13 a_76_122h y 0.32f
C14 f e 0.09f
C15 y e 0.21f
C16 a_56_8h y 0.03f
C17 d vdd 0.11f
C18 vdd b 0.11f
C19 d b 0.01f
C20 d a_66_8h 0.01f
C21 vdd c 0.11f
C22 a vdd 0.11f
C23 a_28_122h vdd 0.96f
C24 d a 0.20f
C25 f vdd 0.11f
C26 b c 0.03f
C27 y gnd 0.19f
C28 a_76_122h vdd 0.33f
C29 a b 0.01f
C30 y vdd 0.39f
C31 d a_28_122h 0.20f
C32 d f 0.08f
C33 vdd e 0.11f
C34 a_28_122h b 0.08f
C35 d y 0.48f
C36 a_76_122h b 0.01f
C37 d e 0.12f
C38 a_76_122h gnd 0.10f
C39 y gnd 0.71f
C40 a_28_122h gnd 0.01f
C41 c gnd 0.48f
C42 b gnd 0.48f
C43 a gnd 0.97f
C44 f gnd 0.45f
C45 d gnd 1.47f
C46 e gnd 1.19f
C47 vdd gnd 2.17f
.ends aoi321_c4_L

* xor_s_L: extracted from layout/mag_t2k60/xor_s.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt xor_s_L a b bb y vdd gnd
M0 y a b vdd CMOSP W=1.26e-06 L=1.8e-07 AD=7.614e-13 AS=6.804e-13 PD=3.96e-06 PS=3.6e-06
M1 y a bb gnd CMOSN W=6.3e-07 L=1.8e-07 AD=4.536e-13 AS=3.402e-13 PD=2.7e-06 PS=2.34e-06
M2 a bb y gnd CMOSN W=6.3e-07 L=1.8e-07 AD=3.402e-13 AS=0 PD=2.34e-06 PS=0
M3 a b y vdd CMOSP W=4.5e-07 L=1.8e-07 AD=2.43e-13 AS=0 PD=1.98e-06 PS=0
C0 bb a 0.22f
C1 gnd y 0.04f
C2 vdd b 0.51f
C3 bb gnd 0.04f
C4 gnd a 0.04f
C5 b y 0.41f
C6 b a 0.18f
C7 vdd y 0.28f
C8 vdd a 0.68f
C9 bb y 0.24f
C10 a y 0.57f
C11 bb gnd 0.01f
C12 y gnd 0.01f
C13 b gnd 0.03f
C14 a gnd 1.69f
C15 vdd gnd 4.23f
.ends xor_s_L

* inv_load_L: extracted from layout/mag_t2k60/inv_load.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt inv_load_L in out vdd gnd
M0 gnd in out gnd CMOSN W=9e-07 L=1.8e-07 AD=4.86e-13 AS=4.86e-13 PD=2.88e-06 PS=2.88e-06
M1 vdd in out vdd CMOSP W=1.8e-06 L=1.8e-07 AD=9.72e-13 AS=9.72e-13 PD=4.68e-06 PS=4.68e-06
C0 vdd out 0.43f
C1 vdd in 0.17f
C2 gnd out 0.11f
C3 out gnd 0.63f
C4 in gnd 0.37f
C5 vdd gnd 3.63f
.ends inv_load_L

* hlff_o_L: extracted from layout/mag_t2k60/hlff_o.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt hlff_o_L d clk q qb vdd gnd
M0 a_153_98h clk vdd vdd CMOSP W=3.6e-07 L=1.8e-07 AD=1.944e-13 AS=2.673e-12 PD=1.8e-06 PS=1.638e-05
M1 gnd a_73_58h a_66_8h gnd CMOSN W=1.8e-06 L=1.8e-07 AD=2.43e-12 AS=1.296e-12 PD=1.476e-05 PS=5.04e-06
M2 a_63_98h a_46_146h vdd vdd CMOSP W=1.35e-06 L=1.8e-07 AD=7.938e-13 AS=0 PD=4.14e-06 PS=0
M3 a_153_98h clk gnd gnd CMOSN W=3.6e-07 L=1.8e-07 AD=1.944e-13 AS=0 PD=1.8e-06 PS=0
M4 a_46_146h clk vdd vdd CMOSP W=5.4e-07 L=1.8e-07 AD=6.48e-13 AS=0 PD=4.68e-06 PS=0
M5 vdd d a_46_146h vdd CMOSP W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M6 vdd a_66_148h a_63_98h vdd CMOSP W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M7 a_66_148h a_63_98h gnd gnd CMOSN W=3.6e-07 L=1.8e-07 AD=1.944e-13 AS=0 PD=1.8e-06 PS=0
M8 gnd a_63_98h qb gnd CMOSN W=5.4e-07 L=1.8e-07 AD=0 AS=2.916e-13 PD=0 PS=2.16e-06
M9 vdd qb q vdd CMOSP W=1.08e-06 L=1.8e-07 AD=0 AS=5.832e-13 PD=0 PS=3.24e-06
M10 vdd a_63_98h qb vdd CMOSP W=1.08e-06 L=1.8e-07 AD=0 AS=5.832e-13 PD=0 PS=3.24e-06
M11 vdd a_153_98h a_133_98h vdd CMOSP W=3.6e-07 L=1.8e-07 AD=0 AS=1.944e-13 PD=0 PS=1.8e-06
M12 gnd qb q gnd CMOSN W=5.4e-07 L=1.8e-07 AD=0 AS=2.916e-13 PD=0 PS=2.16e-06
M13 a_116_8h a_73_58h gnd gnd CMOSN W=9e-07 L=1.8e-07 AD=6.48e-13 AS=0 PD=3.24e-06 PS=0
M14 gnd a_133_98h a_73_58h gnd CMOSN W=3.6e-07 L=1.8e-07 AD=0 AS=1.944e-13 PD=0 PS=1.8e-06
M15 a_126_8h clk a_116_8h gnd CMOSN W=9e-07 L=1.8e-07 AD=6.48e-13 AS=0 PD=3.24e-06 PS=0
M16 a_56_8h d a_46_146h gnd CMOSN W=1.44e-06 L=1.8e-07 AD=1.231e-12 AS=7.776e-13 PD=5.04e-06 PS=3.96e-06
M17 a_133_98h a_153_98h gnd gnd CMOSN W=3.6e-07 L=1.8e-07 AD=1.944e-13 AS=0 PD=1.8e-06 PS=0
M18 a_63_98h a_46_146h a_126_8h gnd CMOSN W=9e-07 L=1.8e-07 AD=5.508e-13 AS=0 PD=3.24e-06 PS=0
M19 a_66_8h clk a_56_8h gnd CMOSN W=1.8e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M20 a_66_148h a_63_98h vdd vdd CMOSP W=3.6e-07 L=1.8e-07 AD=1.944e-13 AS=0 PD=1.8e-06 PS=0
M21 vdd a_73_58h a_46_146h vdd CMOSP W=5.4e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M22 a_73_58h a_133_98h vdd vdd CMOSP W=3.6e-07 L=1.8e-07 AD=1.944e-13 AS=0 PD=1.8e-06 PS=0
M23 gnd a_66_148h a_63_98h gnd CMOSN W=3.6e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
C0 vdd a_66_148h 0.90f
C1 vdd d 0.26f
C2 a_46_146h a_63_98h 0.40f
C3 a_66_148h qb 0.36f
C4 qb d 0.15f
C5 a_133_98h gnd 0.07f
C6 a_63_98h gnd 0.12f
C7 vdd q 0.43f
C8 q qb 0.08f
C9 a_153_98h clk 0.32f
C10 a_153_98h a_73_58h 0.21f
C11 vdd a_46_146h 0.96f
C12 a_116_8h a_63_98h 0.01f
C13 qb a_46_146h 0.43f
C14 clk a_73_58h 0.99f
C15 qb gnd 0.15f
C16 a_153_98h a_133_98h 0.49f
C17 a_66_8h clk 0.01f
C18 a_133_98h clk 0.01f
C19 clk a_63_98h 0.75f
C20 a_133_98h a_73_58h 0.34f
C21 a_66_148h a_46_146h 0.49f
C22 a_73_58h a_63_98h 0.77f
C23 a_46_146h d 0.08f
C24 a_66_148h gnd 0.07f
C25 vdd a_153_98h 0.47f
C26 q gnd 0.08f
C27 vdd clk 0.63f
C28 vdd a_73_58h 0.70f
C29 qb clk 0.18f
C30 qb a_73_58h 0.04f
C31 a_46_146h gnd 0.08f
C32 qb a_56_8h 0.03f
C33 vdd a_133_98h 1.22f
C34 vdd a_63_98h 0.99f
C35 a_66_8h qb 0.01f
C36 a_66_148h clk 0.38f
C37 clk d 0.10f
C38 qb a_63_98h 0.06f
C39 a_66_148h a_73_58h 0.39f
C40 a_153_98h gnd 0.07f
C41 vdd qb 1.47f
C42 clk a_46_146h 0.34f
C43 a_66_148h a_133_98h 0.07f
C44 a_73_58h a_46_146h 0.73f
C45 a_66_148h a_63_98h 0.51f
C46 clk gnd 0.01f
C47 d a_63_98h 0.04f
C48 a_73_58h gnd 0.07f
C49 a_63_98h a_126_8h 0.01f
C50 q gnd 0.65f
C51 a_153_98h gnd 1.52f
C52 a_133_98h gnd 1.20f
C53 a_66_148h gnd 2.11f
C54 a_46_146h gnd 0.02f
C55 a_73_58h gnd 0.71f
C56 a_63_98h gnd 2.21f
C57 d gnd 0.34f
C58 clk gnd 2.59f
C59 qb gnd 1.36f
C60 vdd gnd 2.67f
.ends hlff_o_L

* cgate_L: extracted from layout/mag8_simd8_t2/cgate.spice (magic, SCN6M_DEEP, caps incl. coupling)
.subckt cgate_L c4b mode cin1 cin1b vdd gnd
M0 gnd c4b cin1 gnd CMOSN W=9e-07 L=1.8e-07 AD=1.037e-12 AS=6.48e-13 PD=6.12e-06 PS=3.24e-06
M1 a_56_133h c4b vdd vdd CMOSP W=1.71e-06 L=1.8e-07 AD=2.462e-12 AS=2.057e-12 PD=9.72e-06 PS=9.72e-06
M2 vdd c4b a_56_133h vdd CMOSP W=1.71e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M3 a_43_68h mode gnd gnd CMOSN W=3.6e-07 L=1.8e-07 AD=1.944e-13 AS=0 PD=1.8e-06 PS=0
M4 a_43_68h mode vdd vdd CMOSP W=7.2e-07 L=1.8e-07 AD=3.888e-13 AS=0 PD=2.52e-06 PS=0
M5 a_56_133h mode cin1 vdd CMOSP W=1.71e-06 L=1.8e-07 AD=0 AS=1.231e-12 PD=0 PS=4.86e-06
M6 c4b a_43_68h cin1b gnd CMOSN W=6.3e-07 L=1.8e-07 AD=3.402e-13 AS=3.402e-13 PD=2.34e-06 PS=2.34e-06
M7 cin1b mode c4b vdd CMOSP W=6.3e-07 L=1.8e-07 AD=4.212e-13 AS=3.402e-13 PD=2.7e-06 PS=2.34e-06
M8 cin1 mode a_56_133h vdd CMOSP W=1.71e-06 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M9 vdd a_43_68h cin1b vdd CMOSP W=4.5e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
M10 cin1 mode gnd gnd CMOSN W=9e-07 L=1.8e-07 AD=0 AS=0 PD=0 PS=0
C0 cin1b vdd 0.54f
C1 gnd cin1b 0.04f
C2 mode a_43_68h 0.33f
C3 mode c4b 0.92f
C4 cin1 mode 0.23f
C5 c4b a_43_68h 0.47f
C6 mode vdd 1.03f
C7 cin1 a_43_68h 0.14f
C8 cin1 c4b 0.25f
C9 a_43_68h vdd 0.76f
C10 gnd a_43_68h 0.07f
C11 c4b vdd 0.58f
C12 gnd c4b 0.11f
C13 cin1 vdd 0.34f
C14 cin1 gnd 0.14f
C15 mode a_56_133h 0.26f
C16 mode cin1b 0.01f
C17 a_56_133h c4b 0.03f
C18 cin1 a_56_133h 0.47f
C19 cin1b c4b 0.30f
C20 a_56_133h vdd 0.32f
C21 cin1 gnd 0.01f
C22 a_56_133h gnd 0.00f
C23 cin1b gnd 0.20f
C24 c4b gnd 0.01f
C25 a_43_68h gnd 2.23f
C26 mode gnd 1.81f
C27 vdd gnd 2.14f
.ends cgate_L
