package pk;
  parameter int P = 2;
endpackage
module m(output int x);
  initial begin : blk
    import pk::*;
    x = P;
  end
endmodule
module top(output int x [3]);
  for (genvar g = 0; g < 3; g++) begin : gb
    m u(.x(x[g]));
  end
endmodule
