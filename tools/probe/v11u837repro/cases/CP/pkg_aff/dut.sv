package pk;
  int a = 3;
endpackage
module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  always_ff @(posedge clk) pk::a <= t;
  assign o = pk::a;
endmodule
