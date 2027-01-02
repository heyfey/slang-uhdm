module t(input [3:0] a, output o);
  typedef logic signed [3:0] t_t;
  wire t_t x = a;
  assign o = x[0];
endmodule
