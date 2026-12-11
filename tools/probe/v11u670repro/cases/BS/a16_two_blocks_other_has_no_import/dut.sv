package pk;
  parameter int P = 2;
endpackage
module top(output int x, output int y);
  initial begin : b1
    import pk::*;
    x = P;
  end
  initial begin : b2
    int P;
    P = 3;
    y = P + 1;
  end
endmodule
