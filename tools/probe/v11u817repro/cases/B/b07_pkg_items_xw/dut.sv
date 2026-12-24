package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
package u;
  import p::K;
  import p::*;
  class C;
    int x = K;
  endclass
endpackage
module top(output int o);
  u::C c;
  assign o = 1;
endmodule
