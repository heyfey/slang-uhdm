package pk;
  parameter int P = 2;
endpackage
module top(output int x, output int y);
  import pk::*;
  initial begin : b1
    x = P;
  end
  import pk::*;
  initial begin : b2
    y = P + 1;
  end
endmodule
