`define DW 8
`define TWO 2
module c #(parameter W = `DW, parameter D = `TWO * `DW) (output [W-1:0] y); assign y = D; endmodule
module top (output [7:0] a, b); c #(.W(8), .D(16)) u0 (.y(a)); c #(.W(`DW), .D(`TWO * `DW)) u1 (.y(b)); endmodule
