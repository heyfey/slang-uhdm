package pk;
  parameter int P = 2;
endpackage
module top(output int x);
  int Q;
  initial begin : blk
    import pk::*;
    x = P;
  end
endmodule
