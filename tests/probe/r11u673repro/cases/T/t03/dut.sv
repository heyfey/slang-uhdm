module top;
  int unsigned i;
  initial begin
    i = $coverage_control(1, 2, 3, $root);
    $coverage_control(1, 2, 3, $root);
  end
endmodule
