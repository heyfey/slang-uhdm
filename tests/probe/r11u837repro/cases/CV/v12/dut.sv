module top(input logic clk, input logic [3:0] x, output logic [31:0] o);
  int a = int'(2.5) + 1;
  assign o = a;
endmodule
