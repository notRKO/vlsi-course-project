* params.sp -- technology setup for CLA v4 (the only file that names the models)
* Model file: TSMC 180nm, BSIM3v3.2 (LEVEL 8). NMOS = CMOSN, PMOS = CMOSP.
.include ../models/TSMC_180nm.txt
.param lam=0.09u
.param supply=1.8

* Device wrappers. W in lambda, L = 2 lambda always.
* ED/ES = drain/source extension in lambda: 5 = contacted node, 3 = uncontacted series node.
.subckt NM d g s b W=10 ED=5 ES=5
M1 d g s b CMOSN W={W*lam} L={2*lam} AD={W*ED*lam*lam} AS={W*ES*lam*lam}
+ PD={2*(W+ED)*lam} PS={2*(W+ES)*lam}
.ends NM

.subckt PM d g s b W=20 ED=5 ES=5
M1 d g s b CMOSP W={W*lam} L={2*lam} AD={W*ED*lam*lam} AS={W*ES*lam*lam}
+ PD={2*(W+ED)*lam} PS={2*(W+ES)*lam}
.ends PM
