module top(output int o);
  time t;
  always_comb o = $bits(t);
endmodule
