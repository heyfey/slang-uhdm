module top;
  int unsigned i;
  initial i = $coverage_get(1, 2, $root);
endmodule
