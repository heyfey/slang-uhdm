parameter int P = 1;
package pk;
  parameter int P = 2;
endpackage
module top(output int a, output int x);
  assign a = P;
  initial begin : blk
    import pk::P;
    x = P;
  end
endmodule
