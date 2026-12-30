`define DW 8
module leaf #(parameter W = `DW, parameter D = 2 * `DW)
  (input logic [W-1:0] a, output logic [W-1:0] b);
  assign b = a;
endmodule
module top(input logic [3:0] a, output logic [3:0] b);
  leaf #(.W(4), .D(`DW)) u(.a(a), .b(b));
endmodule
