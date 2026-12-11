module top;
  int unsigned i;
  initial i = $coverage_merge(1, "x") + $coverage_control(1, 2, 3, $root);
endmodule
