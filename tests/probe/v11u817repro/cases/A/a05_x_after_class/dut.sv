package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::*;
class C;
  int x;
endclass
import p::K;
module top(output int o);
  C c;
  assign o = K;
endmodule
