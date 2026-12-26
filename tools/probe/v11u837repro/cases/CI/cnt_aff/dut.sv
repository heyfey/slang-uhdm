module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  parameter P = 7;
  int a = $countones(4'b1011);
  always_ff @(posedge clk) a <= t;
  assign o = a;
endmodule
