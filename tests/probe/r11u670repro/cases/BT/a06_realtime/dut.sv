module top(output int o);
  realtime t;
  assign o = $bits(t);
endmodule
