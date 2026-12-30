`define DW 8
`define TWO 2
module leaf #(parameter W = `DW, parameter D = `TWO * `DW)
  (input logic [W-1:0] a, output logic [W-1:0] b);
  assign b = a;
endmodule
module top(input logic [7:0] a, output logic [7:0] b, output logic [7:0] c);
  leaf #(.W(8), .D(16)) u(.a(a), .b(b));
  leaf #(.W(`DW), .D(`TWO * `DW)) v(.a(a), .b(c));
endmodule
