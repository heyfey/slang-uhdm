package p;
  typedef logic [3:0] t_t;
endpackage
module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input p::t_t x, output o);
  assign o = x[0];
endmodule
