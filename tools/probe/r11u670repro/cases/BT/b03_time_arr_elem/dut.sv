module top(output int o);
  time t [3];
  assign o = $bits(t[1]);
endmodule
