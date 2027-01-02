typedef logic [3:0] b_t;
typedef b_t t_t;
module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
