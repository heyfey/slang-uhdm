module top (output int o);
  enum {P, Q} v;
  assign o = $bits(v);
endmodule
