package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
module top(output int o);
  import p::*;
  import p::K;
  class C;
    int x = K;
  endclass
  C c;
  assign o = K + L;
endmodule
