typedef reg [2:0] t_t;
module t(input c, input [2:0] a, output [2:0] o);
  s u(.c(c), .a(a), .y(o));
endmodule
module s(input c, input [2:0] a, output t_t y);
  always @(posedge c) y <= a;
endmodule
