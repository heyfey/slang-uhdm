package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
import p::K;
module top;
  class C;
    int x;
  endclass
  C c;
endmodule
