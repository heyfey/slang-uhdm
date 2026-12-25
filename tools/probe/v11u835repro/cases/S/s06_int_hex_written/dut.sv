module top(input logic clk, input logic [15:0] t, output logic [3:0] y);
  int x = 8'h3;
  always_ff @(posedge clk) x <= t;
  assign y = x;
endmodule
