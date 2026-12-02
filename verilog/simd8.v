`timescale 1ns/1ps

module cla4_core (
    input  [3:0] a,
    input  [3:0] b,
    input        c0,
    output [3:0] s,
    output       c4
);
    wire [3:0] p = a ^ b;
    wire [3:0] g = a & b;
    wire c1 = g[0] | (p[0] & c0);
    wire c2 = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c0);
    wire c3 = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c0);
    assign c4 = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
              | (p[3] & p[2] & p[1] & p[0] & c0);
    assign s = p ^ {c3, c2, c1, c0};
endmodule

module simd8_core (
    input  [7:0] a,
    input  [7:0] b,
    input        c0,
    input        simd_mode,
    output [7:0] s,
    output       cout0,
    output       cout1
);
    wire c0_cla1 = cout0 & ~simd_mode;

    cla4_core u_cla0 (.a(a[3:0]), .b(b[3:0]), .c0(c0),      .s(s[3:0]), .c4(cout0));
    cla4_core u_cla1 (.a(a[7:4]), .b(b[7:4]), .c0(c0_cla1), .s(s[7:4]), .c4(cout1));
endmodule

module baseline8_core (
    input  [7:0] a,
    input  [7:0] b,
    input        c0,
    output [7:0] s,
    output       cout
);
    wire c4;

    cla4_core u_cla0 (.a(a[3:0]), .b(b[3:0]), .c0(c0), .s(s[3:0]), .c4(c4));
    cla4_core u_cla1 (.a(a[7:4]), .b(b[7:4]), .c0(c4), .s(s[7:4]), .c4(cout));
endmodule

module simd8_beh (
    input            clk,
    input            rst,
    input      [7:0] a,
    input      [7:0] b,
    input            c0,
    input            simd_mode,
    output reg [7:0] s,
    output reg       cout0,
    output reg       cout1
);
    reg  [7:0] ar, br;
    reg        cr, mr;
    wire [7:0] sn;
    wire       c0n, c1n;

    simd8_core u_core (.a(ar), .b(br), .c0(cr), .simd_mode(mr), .s(sn), .cout0(c0n), .cout1(c1n));

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ar <= 8'b0; br <= 8'b0; cr <= 1'b0; mr <= 1'b0;
            s  <= 8'b0; cout0 <= 1'b0; cout1 <= 1'b0;
        end else begin
            ar <= a; br <= b; cr <= c0; mr <= simd_mode;
            s  <= sn; cout0 <= c0n; cout1 <= c1n;
        end
    end
endmodule

module top_simd8 (
    input        clk,
    input  [7:0] a,
    input  [7:0] b,
    input        cin,
    input        simd_mode,
    output [7:0] sum,
    output       cout_lo,
    output       cout,
    output [7:0] pmod_sum,
    output       pmod_cout_lo,
    output       pmod_cout
);
    simd8_beh u_simd8 (.clk(clk), .rst(1'b0), .a(a), .b(b), .c0(cin), .simd_mode(simd_mode),
                       .s(sum), .cout0(cout_lo), .cout1(cout));

    assign pmod_sum     = sum;
    assign pmod_cout_lo = cout_lo;
    assign pmod_cout    = cout;
endmodule
