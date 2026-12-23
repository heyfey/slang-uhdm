parameter int P = 1;
package pk;
  parameter int P = 2;
endpackage
module m(output int a, output int x);
  assign a = P;
  initial begin : blk
    import pk::*;
    x = P;
  end
endmodule
module top(output int a, output int b, output int x, output int y);
  m u1(.a(a), .x(x));
  m u2(.a(b), .x(y));
endmodule
