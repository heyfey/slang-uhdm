module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  byte a = 3;
  always_ff @(posedge clk) a <= t[7:0];
  assign o = a;
endmodule
