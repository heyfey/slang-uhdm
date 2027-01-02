typedef logic [3:0] t_t;
module t(input [3:0] a, output o);
  m u(.a(a), .o(o));
endmodule
module m(input [3:0] a, output o);
  s v(.x(a), .o(o));
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
