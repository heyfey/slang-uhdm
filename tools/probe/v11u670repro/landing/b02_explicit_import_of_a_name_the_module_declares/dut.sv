package pk;
  parameter int x = 5;
  typedef logic [3:0] n_t;
endpackage
module top(output int r, output logic [3:0] q);
  logic [7:0] x;
  assign q = x[3:0];
  initial begin : blk
    import pk::x;
    import pk::n_t;
    n_t v;
    v = 4'd3;
    r = x + v;
  end
endmodule
