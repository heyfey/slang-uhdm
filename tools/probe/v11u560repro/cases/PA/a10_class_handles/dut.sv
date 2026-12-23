package p;
  class C;
    int x;
  endclass
  class D #(int N = 4);
    logic [N-1:0] y;
  endclass
  typedef C CT;
  C h;
  D #(8) dh;
  CT th;
  C ha[2];
  C hq[$];
endpackage
import p::*;
module top;
  initial h = new;
endmodule
