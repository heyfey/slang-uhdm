module top (output int o);
  enum {A, B} v [3];
  assign o = $bits(v[1]);
endmodule
