package pk;
  parameter int P = 2;
endpackage
module m(output int x);
  import pk::*;
  initial begin : blk
    x = P;
  end
endmodule
module top(output int x [3]);
  m u [3] (.x(x));
endmodule
