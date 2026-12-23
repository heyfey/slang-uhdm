module top(output int o);
  real t;
  assign o = $bits(t);
endmodule
