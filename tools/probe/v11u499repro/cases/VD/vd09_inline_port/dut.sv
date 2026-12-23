module top (input enum {A, B} i, output int o);
  assign o = $bits(i);
endmodule
