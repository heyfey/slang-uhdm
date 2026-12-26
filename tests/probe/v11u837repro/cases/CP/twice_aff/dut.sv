module ch(input logic clk, input logic [31:0] t, output logic [31:0] o);
  int a = 3;
  always_ff @(posedge clk) a <= t;
  assign o = a;
endmodule
module top(input logic clk, input logic [31:0] t, output logic [31:0] o1, output logic [31:0] o2);
  ch c1(.clk(clk), .t(t), .o(o1));
  ch c2(.clk(clk), .t(t), .o(o2));
endmodule
