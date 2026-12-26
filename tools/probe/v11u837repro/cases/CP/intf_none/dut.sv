interface ifc(input logic clk, input logic [31:0] t);
  int a = 3;
endinterface
module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  ifc i(clk, t);
  assign o = i.a;
endmodule
