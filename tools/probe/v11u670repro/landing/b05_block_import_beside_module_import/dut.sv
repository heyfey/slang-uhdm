package pk;
  typedef logic [3:0] n_t;
  parameter int K = 3;
endpackage
module top(input pk::n_t d, output pk::n_t q, output int r);
  import pk::n_t;
  n_t m;
  assign q = m;
  always_comb begin : blk
    import pk::n_t;
    import pk::K;
    n_t v;
    v = d;
    m = v + K;
  end
  final begin : fin
    import pk::*;
    r = K;
  end
endmodule
