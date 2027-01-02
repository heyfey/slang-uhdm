typedef logic [3:0] t_t;
module t(input [3:0] a, output o);
  s u(.x(a), .y(a), .o(o));
endmodule
module s(input t_t x, input t_t y, output o);
  assign o = x[0] ^ y[0];
endmodule
