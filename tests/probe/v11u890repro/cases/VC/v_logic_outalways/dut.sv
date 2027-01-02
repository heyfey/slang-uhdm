typedef logic [3:0] t_t;
module t(input c, input [3:0] a, output [3:0] o);
  s u(.c(c), .a(a), .y(o));
endmodule
module s(input c, input [3:0] a, output t_t y);
  always @(posedge c) y <= a;
endmodule
