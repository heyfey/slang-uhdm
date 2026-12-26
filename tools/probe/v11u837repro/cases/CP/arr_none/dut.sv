module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  int a [2] = '{3, 4};
  assign o = a[0];
endmodule
