module top(output int o);
  logic t;
  assign o = $bits(t);
endmodule
