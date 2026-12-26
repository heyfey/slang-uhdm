module top(input logic clk, input logic [3:0] x, output logic [31:0] o);
  int a = int'(2.1 * 3.7);
  assign o = a;
endmodule
