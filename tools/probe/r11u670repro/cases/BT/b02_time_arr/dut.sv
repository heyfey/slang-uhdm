module top(output int o);
  time t [3];
  assign o = $bits(t);
endmodule
