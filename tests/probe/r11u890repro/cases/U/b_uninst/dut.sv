typedef logic [3:0] t_t;
module t(input [3:0] a, output o);
  assign o = a[0];
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
