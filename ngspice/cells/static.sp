* static.sp -- v3 static front end (spec section 5). Widths in lambda.
* AOI22: y = NOT(a.b + c.d)
.subckt aoi22 a b c d y vdd gnd WN=20 WP=40
XN1 y a n1 gnd NM W={WN} ED=5 ES=3
XN2 n1 b gnd gnd NM W={WN} ED=3 ES=5
XN3 y c n2 gnd NM W={WN} ED=5 ES=3
XN4 n2 d gnd gnd NM W={WN} ED=3 ES=5
XP1 m a vdd vdd PM W={WP}
XP2 m b vdd vdd PM W={WP}
XP3 y c m vdd PM W={WP}
XP4 y d m vdd PM W={WP}
.ends aoi22

.subckt nand2 a b y vdd gnd WN=20 WP=20
XN1 y a n gnd NM W={WN} ED=5 ES=3
XN2 n b gnd gnd NM W={WN} ED=3 ES=5
XP1 y a vdd vdd PM W={WP}
XP2 y b vdd vdd PM W={WP}
.ends nand2

* OAI21: y = NOT(a.(b + c))
.subckt oai21 a b c y vdd gnd WN=20 WPA=20 WPB=40
XN1 y a n gnd NM W={WN}
XN2 n b gnd gnd NM W={WN}
XN3 n c gnd gnd NM W={WN}
XP1 y a vdd vdd PM W={WPA}
XP2 y b m vdd PM W={WPB} ED=5 ES=3
XP3 m c vdd vdd PM W={WPB} ED=3 ES=5
.ends oai21

* p = a XOR b = AOI22(a, b, ab, bb);  pb = XNOR = AOI22(a, bb, ab, b)
.subckt xor_s a ab b bb p vdd gnd WN=20 WP=40
X1 a b ab bb p vdd gnd aoi22 WN={WN} WP={WP}
.ends xor_s
.subckt xnor_s a ab b bb pb vdd gnd WN=20 WP=40
X1 a bb ab b pb vdd gnd aoi22 WN={WN} WP={WP}
.ends xnor_s
