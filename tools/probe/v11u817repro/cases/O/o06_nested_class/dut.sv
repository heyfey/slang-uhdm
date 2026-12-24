package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::*;
import p::K;
class C;
  class D;
    int y = K;
  endclass
  int x = K;
endclass
module top(output int o);
  C c;
  assign o = 1;
endmodule
