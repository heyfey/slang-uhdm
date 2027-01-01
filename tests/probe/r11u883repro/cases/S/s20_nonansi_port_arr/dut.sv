module t(p, o);
  input signed [7:0] p [3:0];
  output o;
  assign o = p[0][0];
endmodule
