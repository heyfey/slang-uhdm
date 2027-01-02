typedef logic [3:0] t_t;
module t(input [3:0] a, output o);
  s u(.a(a), .o(o));
endmodule
module s(input [3:0] a, output o);
  t_t x;
  assign x = a;
  assign o = x[0];
endmodule
