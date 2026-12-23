module top (output int o);
  enum {A, B} [1:0] v;
  assign o = $bits(v);
endmodule
