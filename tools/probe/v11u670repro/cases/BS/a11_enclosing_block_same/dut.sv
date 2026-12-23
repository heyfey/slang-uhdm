package pk;
  parameter int P = 2;
endpackage
module top(output int x);
  initial begin : outer
    int P;
    P = 9;
    begin : inner
      import pk::*;
      x = P;
    end
  end
endmodule
