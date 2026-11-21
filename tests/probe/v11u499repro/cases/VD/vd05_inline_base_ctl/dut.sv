module top (output int o);
  enum bit [7:0] {A, B} v;
  assign o = $bits(v);
endmodule
