`timescale 1ns/1ps
module tb_simd8;
    reg        clk = 0, rst = 1;
    reg  [7:0] a = 0, b = 0;
    reg        c0 = 0, m = 0;
    wire [7:0] s, sc, sb;
    wire       co0, co1, cc0, cc1, cb;
    reg  [9:0] e, exp1, exp2;
    reg        v1, v2;
    reg  [7:0] a_d1, b_d1, a_s, b_s;
    reg        c0_d1, m_d1, c0_s, m_s;
    integer    i, errc, errb, errr, n;

    simd8_core     u_comb (.a(a), .b(b), .c0(c0), .simd_mode(m), .s(sc), .cout0(cc0), .cout1(cc1));
    baseline8_core u_base (.a(a), .b(b), .c0(c0), .s(sb), .cout(cb));
    simd8_beh      dut    (.clk(clk), .rst(rst), .a(a), .b(b), .c0(c0), .simd_mode(m),
                           .s(s), .cout0(co0), .cout1(co1));

    function [9:0] model(input [7:0] fa, input [7:0] fb, input fc, input fm);
        reg [4:0] lo, hi;
        reg [8:0] full;
        begin
            lo   = fa[3:0] + fb[3:0] + fc;
            hi   = fa[7:4] + fb[7:4];
            full = fa + fb + fc;
            if (fm) model = {lo[4], hi[4], hi[3:0], lo[3:0]};
            else    model = {lo[4], full[8], full[7:0]};
        end
    endfunction

    always #5 clk = ~clk;

    always @(posedge clk) begin
        exp1 <= model(a, b, c0, m);
        exp2 <= exp1;
        a_d1 <= a;  b_d1 <= b;  c0_d1 <= c0;  m_d1 <= m;
        a_s  <= a_d1; b_s <= b_d1; c0_s <= c0_d1; m_s <= m_d1;
        v1   <= !rst;
        v2   <= v1;
    end

    always @(negedge clk) if (v2) begin
        n = n + 1;
        if ({co0, co1, s} !== exp2) begin
            errr = errr + 1;
            if (errr < 10) $display("REG FAIL t=%0t got %b exp %b", $time, {co0, co1, s}, exp2);
        end
    end

    task apply(input [7:0] ta, input [7:0] tb_, input tc, input tm);
        begin
            @(negedge clk);
            a = ta; b = tb_; c0 = tc; m = tm;
        end
    endtask

    initial begin
        $dumpfile("tb_simd8.vcd");
        $dumpvars(0, tb_simd8);
        errc = 0; errb = 0; errr = 0; n = 0; v1 = 0; v2 = 0;

        $dumpoff;
        for (i = 0; i < (1 << 18); i = i + 1) begin
            {m, a, b, c0} = i;
            #1;
            e = model(a, b, c0, m);
            if ({cc0, cc1, sc} !== e) begin
                errc = errc + 1;
                if (errc < 10) $display("COMB FAIL m=%b a=%h b=%h c0=%b got %b exp %b", m, a, b, c0, {cc0, cc1, sc}, e);
            end
            if (!m && {cb, sb} !== a + b + c0) errb = errb + 1;
        end
        $display("combinational simd8: 2^17 vectors x 2 modes, %0d errors; baseline8: 2^17 vectors, %0d errors", errc, errb);

        #2 rst = 0;
        for (i = 0; i < (1 << 18); i = i + 1) apply(i[16:9], i[8:1], i[0], i[17]);
        $dumpon;
        apply(8'hFF, 8'h00, 0, 0);
        apply(8'hFF, 8'h00, 1, 0);
        apply(8'hFF, 8'h00, 0, 0);
        apply(8'hFF, 8'h00, 1, 1);
        apply(8'hFF, 8'h00, 0, 1);
        apply(8'hFF, 8'h00, 1, 1);
        apply(8'h0F, 8'h01, 0, 0);
        apply(8'h0F, 8'h01, 0, 1);
        apply(8'h0F, 8'h01, 0, 0);
        apply(8'h0F, 8'h01, 0, 1);
        apply(8'hFF, 8'hFF, 1, 0);
        apply(8'hFF, 8'hFF, 1, 1);
        apply(8'h88, 8'h88, 0, 0);
        apply(8'h88, 8'h88, 0, 1);
        repeat (3) @(negedge clk);
        $display("registered simd8_beh: %0d checks (2^17 x 2 modes + Q9 + mode switch), %0d errors", n, errr);
        if (errc == 0 && errb == 0 && errr == 0) $display("ALL PASS");
        else $display("FAILED");
        $finish;
    end
endmodule
