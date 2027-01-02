typedef logic signed [3:0] t_t;
module t(input t_t x, output o);
  assign o = x[0];
endmodule
