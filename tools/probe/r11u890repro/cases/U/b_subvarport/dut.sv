typedef logic [3:0] t_t;
module t(input [3:0] a, output [3:0] o);
  s u(.a(a), .y(o));
endmodule
module s(input [3:0] a, output var t_t y);
  assign y = a;
endmodule
