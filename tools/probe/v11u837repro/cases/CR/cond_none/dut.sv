module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  int a = 3;
  assign o = clk ? a : 0;
endmodule
