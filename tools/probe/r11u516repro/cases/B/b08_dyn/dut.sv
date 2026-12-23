module top(output int o);
  byte m [];
  assign o = $bits(m[0]);
endmodule
