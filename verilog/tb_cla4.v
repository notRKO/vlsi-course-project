`timescale 1ns/1ps
module tb_cla4;
    reg        clk = 0, rst = 1;
    reg  [3:0] a = 0, b = 0;
    reg        c0 = 0;
    wire [3:0] s, sc;
    wire       cout, cc;
    reg  [4:0] exp1, exp2;
    reg        v1, v2;
    reg  [3:0] a_d1, b_d1, a_s, b_s;
    reg        c0_d1, c0_s;
    integer    i, errc, errr, n;

    cla4_core u_comb (.a(a), .b(b), .c0(c0), .s(sc), .c4(cc));
    cla4_beh  dut    (.clk(clk), .rst(rst), .a(a), .b(b), .c0(c0), .s(s), .cout(cout));

    always #5 clk = ~clk;

    always @(posedge clk) begin
        exp1 <= a + b + c0;
        exp2 <= exp1;
        a_d1 <= a;  b_d1 <= b;  c0_d1 <= c0;
        a_s  <= a_d1; b_s <= b_d1; c0_s <= c0_d1;
        v1   <= !rst;
        v2   <= v1;
    end

    always @(negedge clk) if (v2) begin
        n = n + 1;
        if ({cout, s} !== exp2) begin
            errr = errr + 1;
            $display("REG FAIL t=%0t got %b exp %b", $time, {cout, s}, exp2);
        end
    end

    task apply(input [3:0] ta, input [3:0] tb_, input tc);
        begin
            @(negedge clk);
            a = ta; b = tb_; c0 = tc;
        end
    endtask

    initial begin
        $dumpfile("tb_cla4.vcd");
        $dumpvars(0, tb_cla4);
        errc = 0; errr = 0; n = 0; v1 = 0; v2 = 0;

        $dumpoff;
        for (i = 0; i < 512; i = i + 1) begin
            {a, b, c0} = i;
            #1;
            if ({cc, sc} !== a + b + c0) begin
                errc = errc + 1;
                $display("COMB FAIL a=%d b=%d c0=%b got %b", a, b, c0, {cc, sc});
            end
        end
        $display("combinational core: 512 vectors, %0d errors", errc);

        $dumpon;
        #2 rst = 0;
        for (i = 0; i < 512; i = i + 1) apply(i[8:5], i[4:1], i[0]);
        apply(4'hF, 4'h0, 0);
        apply(4'hF, 4'h0, 1);
        apply(4'hF, 4'h0, 0);
        apply(4'hF, 4'h0, 1);
        apply(4'hF, 4'h0, 0);
        repeat (3) @(negedge clk);
        $display("registered cla4_beh: %0d checks (512 exhaustive + Q9), %0d errors", n, errr);
        if (errc == 0 && errr == 0) $display("ALL PASS");
        else $display("FAILED");
        $finish;
    end
endmodule
