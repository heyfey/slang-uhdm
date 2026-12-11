package pk;
  parameter int K = 3;
endpackage
module top(output int r, output int s);
  initial begin : blk
    import pk::*;
    r = K;
  end
  if (1) begin : g
    import pk::K;
    assign s = K;
  end
endmodule
