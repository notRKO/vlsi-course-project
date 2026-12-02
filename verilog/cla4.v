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

module cla4_beh (
    input            clk,
    input            rst,
    input      [3:0] a,
    input      [3:0] b,
    input            c0,
    output reg [3:0] s,
    output reg       cout
);
    reg  [3:0] ar, br;
    reg        cr;
    wire [3:0] sn;
    wire       cn;

    cla4_core u_core (.a(ar), .b(br), .c0(cr), .s(sn), .c4(cn));

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ar <= 4'b0; br <= 4'b0; cr <= 1'b0;
            s  <= 4'b0; cout <= 1'b0;
        end else begin
            ar <= a; br <= b; cr <= c0;
            s  <= sn; cout <= cn;
        end
    end
endmodule

module top_cla4 (
    input        clk,
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output [3:0] sum,
    output       cout,
    output [3:0] pmod_sum,
    output       pmod_cout
);
    cla4_beh u_cla4 (.clk(clk), .rst(1'b0), .a(a), .b(b), .c0(cin), .s(sum), .cout(cout));

    assign pmod_sum  = sum;
    assign pmod_cout = cout;
endmodule
