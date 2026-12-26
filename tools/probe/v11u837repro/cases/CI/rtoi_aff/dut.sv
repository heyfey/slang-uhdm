module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  parameter P = 7;
  int a = $rtoi(2.5);
  always_ff @(posedge clk) a <= t;
  assign o = a;
endmodule
