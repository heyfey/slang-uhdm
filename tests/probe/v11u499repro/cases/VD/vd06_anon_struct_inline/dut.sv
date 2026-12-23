module top (output int o);
  struct { enum {A, B} f; byte g; } s;
  assign o = $bits(s);
endmodule
