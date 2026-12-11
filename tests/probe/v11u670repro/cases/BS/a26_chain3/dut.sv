package pk;
  parameter int P = 2;
endpackage
module c(output int x);
  initial begin : blk
    import pk::*;
    x = P;
  end
endmodule
module b(output int x);
  c u(.x(x));
endmodule
module top(output int x);
  b u(.x(x));
endmodule
