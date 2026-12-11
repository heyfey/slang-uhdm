package pk;
  typedef logic [3:0] n_t;
  parameter int K = 3;
endpackage
module top(output int r);
  import pk::n_t;
  n_t m;
  initial begin : blk
    import pk::*;
    m = 4'd1;
    r = K + m;
  end
endmodule
