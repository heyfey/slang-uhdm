module top(output int o);
  integer t;
  assign o = $bits(t);
endmodule
