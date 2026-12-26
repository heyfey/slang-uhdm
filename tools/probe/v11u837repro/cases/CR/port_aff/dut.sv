module ch(input logic [31:0] i, output logic [31:0] o);
  assign o = i;
endmodule
module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  int a = 3;
  always_ff @(posedge clk) a <= t;
  ch c(.i(a), .o(o));
endmodule
