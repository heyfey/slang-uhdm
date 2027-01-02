typedef logic [3:0] t_t;
module t(input [3:0] a, output o1, o2);
  s u1(.x(a), .o(o1));
  s u2(.x(a), .o(o2));
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
