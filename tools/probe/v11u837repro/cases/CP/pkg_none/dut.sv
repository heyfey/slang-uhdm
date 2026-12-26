package pk;
  int a = 3;
endpackage
module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  assign o = pk::a;
endmodule
