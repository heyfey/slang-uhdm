module top(output int o);
  time t;
  assign o = $bits(t) + 1;
endmodule
