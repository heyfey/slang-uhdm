module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  int a = 3;
  always_ff @(posedge clk) a <= t;
  always_comb o = a;
endmodule
