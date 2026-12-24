// § forInitPathBaseLhs825: a variable of a generate block named through the block as the for-init target
module top(output int o);
  for (genvar g = 0; g < 1; g++) begin : gb
    int y;
  end
  initial begin o = 0; for (gb[0].y = 0; gb[0].y < 2; gb[0].y++) o++; end
endmodule
