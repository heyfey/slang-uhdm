package p;
  parameter int W = 8;
  interface class ic;
    pure virtual function void f(int a = W);
  endclass
endpackage
module top;
endmodule
