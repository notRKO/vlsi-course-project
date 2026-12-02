basic.sp        - inverters (inv, inv_unit, inv_load) and NOR2
static.sp       - NAND2, OAI21, AOI22, XOR / XNOR
cla_gates.sp    - CLA gates: 6T TG XOR, AOI21, AOI321
tgms.sp         - TG master-slave flip-flop (input flops)
hlff.sp         - hybrid latch flip-flop (output flops)
layout_cells.sp - leaf cells extracted from the MAGIC layout (names end in _L):
                  pg, tgms_d, tgms_c, oai21_g, nor2_p, oai21_c1, aoi21_c,
                  aoi321_c4, xor_s, inv_load, hlff_o, cgate
