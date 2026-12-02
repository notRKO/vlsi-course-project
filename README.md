Registered 4-bit carry look-ahead adder in 180 nm CMOS (NGSPICE + MAGIC), an 8-bit
SIMD-reconfigurable adder built from two copies of it, and both designs in Verilog on an FPGA
(RealDigital Boolean board).

## Results (4-bit CLA)

| | Schematic | Post-layout |
|---|---|---|
| Worst-case delay (c0 → S3) | 284.9 ps | 388.3 ps |
| Max. clock frequency | 1.695 GHz | 1.493 GHz |
| Average power at f_max | 2.446 mW | 3.056 mW |
| Layout area | – | 95.4 × 72.0 µm |

## Folders

| Folder | Contents |
|---|---|
| `ngspice/` | SPICE netlists (schematic and layout-extracted) and testbenches |
| `layout/` | MAGIC layouts of the 4-bit CLA, 8-bit baseline and 8-bit SIMD adders |
| `stick_diagrams/` | stick diagrams of every cell |
| `verilog/` | behavioural Verilog, testbenches and FPGA constraint files |

## Running

SPICE (ngspice), from inside `ngspice/tb`:
```
ngspice tb_q9_post.sp
```

Verilog (Icarus Verilog), from inside `verilog`:
```
iverilog -g2012 -o cla4 tb_cla4.v cla4.v && vvp cla4
iverilog -g2012 -o simd8 tb_simd8.v simd8.v && vvp simd8
```

MAGIC, from inside `layout/cla4`:
```
magic -T ../SCN6M_DEEP.09.tech27 cla4
```

## Tools

NGSPICE, MAGIC (SCN6M_DEEP, λ = 0.09 µm), Icarus Verilog / GTKWave, Vivado 2026.1.
