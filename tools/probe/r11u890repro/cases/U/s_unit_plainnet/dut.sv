typedef logic signed [3:0] t_t;
module t(input [3:0] a, output o);
  wire t_t x;
  assign x = a;
  assign o = x[0];
endmodule
