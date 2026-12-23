module top(output int o);
  realtime t;
  always_comb o = $bits(t);
endmodule
