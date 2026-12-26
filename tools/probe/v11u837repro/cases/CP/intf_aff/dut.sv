interface ifc(input logic clk, input logic [31:0] t);
  int a = 3;
  always_ff @(posedge clk) a <= t;
endinterface
module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  ifc i(clk, t);
  assign o = i.a;
endmodule
