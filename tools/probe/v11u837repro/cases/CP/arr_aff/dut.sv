module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  int a [2] = '{3, 4};
  always_ff @(posedge clk) a[0] <= t;
  assign o = a[0];
endmodule
