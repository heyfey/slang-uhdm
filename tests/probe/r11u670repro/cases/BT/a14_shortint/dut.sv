module top(output int o);
  shortint t;
  assign o = $bits(t);
endmodule
