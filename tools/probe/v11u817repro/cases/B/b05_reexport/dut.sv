package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
package r;
  import p::K;
  export p::K;
endpackage
import r::*;
import p::K;
class C;
  int x = K;
endclass
module top(output int o);
  C c;
  assign o = K;
endmodule
