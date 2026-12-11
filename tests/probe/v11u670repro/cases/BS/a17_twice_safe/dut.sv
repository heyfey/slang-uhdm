package pk;
  parameter int P = 2;
endpackage
module m(output int x);
  initial begin : blk
    import pk::*;
    x = P;
  end
endmodule
module top(output int x, output int y);
  m u1(.x(x));
  m u2(.x(y));
endmodule
