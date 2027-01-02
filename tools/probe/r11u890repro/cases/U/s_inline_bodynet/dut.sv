module t(input [3:0] a, output o);
  wire logic signed [3:0] x = a;
  assign o = x[0];
endmodule
