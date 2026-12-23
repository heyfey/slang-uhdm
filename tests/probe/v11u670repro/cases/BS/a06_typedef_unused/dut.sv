typedef logic [3:0] n_t;
package pk;
  typedef logic [7:0] n_t;
endpackage
module top(output int x);
  logic [3:0] m;
  initial begin : blk
    import pk::*;
    n_t v;
    v = 8'hff;
    x = v;
  end
endmodule
