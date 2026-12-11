package pk;
  typedef logic [3:0] n_t;
  parameter int K = 3;
endpackage
module top(output int r);
  int K;
  initial begin : blk
    import pk::*;
    r = K;
  end
endmodule
