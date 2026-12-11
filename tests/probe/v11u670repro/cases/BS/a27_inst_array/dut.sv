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
  m u [3] (.x(x));
endmodule
