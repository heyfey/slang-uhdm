module top;
  int unsigned i;
  initial i = $coverage_control(1, 2, 3, $root);
endmodule
