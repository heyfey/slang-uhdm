package p1;
  parameter int K = 1;
endpackage
package p2;
  parameter int K = 2;
endpackage
module top(output int a, output int b);
  initial begin : ba
    import p1::*;
    a = K;
  end
  initial begin : bb
    import p2::*;
    b = K;
  end
endmodule
