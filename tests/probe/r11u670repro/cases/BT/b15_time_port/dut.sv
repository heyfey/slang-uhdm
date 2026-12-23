module top(input time t, output int o);
  assign o = $bits(t);
endmodule
