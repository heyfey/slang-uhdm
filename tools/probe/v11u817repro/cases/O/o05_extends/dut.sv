package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::K;
import p::*;
class B;
  int x = K;
endclass
class C extends B;
  int y = L;
endclass
module top(output int o);
  C c;
  assign o = 1;
endmodule
