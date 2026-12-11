module top(output int unsigned o);
  assign o = $coverage_get(1, 2, $root);
endmodule
