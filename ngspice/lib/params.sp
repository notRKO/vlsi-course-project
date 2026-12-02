.include ../models/TSMC_180nm.txt
.param lam=0.09u
.param supply=1.8

.subckt NM d g s b W=10 ED=5 ES=5
M1 d g s b CMOSN W={W*lam} L={2*lam} AD={W*ED*lam*lam} AS={W*ES*lam*lam}
+ PD={2*(W+ED)*lam} PS={2*(W+ES)*lam}
.ends NM

.subckt PM d g s b W=20 ED=5 ES=5
M1 d g s b CMOSP W={W*lam} L={2*lam} AD={W*ED*lam*lam} AS={W*ES*lam*lam}
+ PD={2*(W+ED)*lam} PS={2*(W+ES)*lam}
.ends PM
