module ch(input logic clk, input logic [31:0] t, output logic [31:0] o);
  int a = 3;
  assign o = a;
endmodule
module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  ch c(.clk(clk), .t(t), .o(o));
  initial c.a = 5;
endmodule
