module top(output int o);
  time t;
  assign o = $bits(t[3]);
endmodule
