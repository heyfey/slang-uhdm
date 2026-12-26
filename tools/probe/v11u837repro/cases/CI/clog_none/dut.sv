module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  parameter P = 7;
  int a = $clog2(9);
  assign o = a;
endmodule
