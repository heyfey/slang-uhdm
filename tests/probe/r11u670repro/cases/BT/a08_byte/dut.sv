module top(output int o);
  byte t;
  assign o = $bits(t);
endmodule
