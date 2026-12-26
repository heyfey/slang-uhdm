int a = 3;
module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  always_ff @(posedge clk) a <= t;
  assign o = a;
endmodule
