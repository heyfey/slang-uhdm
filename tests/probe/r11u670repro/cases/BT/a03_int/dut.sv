module top(output int o);
  int t;
  assign o = $bits(t);
endmodule
