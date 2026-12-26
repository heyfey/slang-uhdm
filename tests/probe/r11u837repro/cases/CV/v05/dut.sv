module top(input logic clk, input logic [3:0] x, output logic [31:0] o);
  int a = 3;
  always_comb a = x;
  assign o = a;
endmodule
