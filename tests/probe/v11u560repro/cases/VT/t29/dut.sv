package p;
  class D #(int N = 4); logic [N-1:0] y; endclass
  D #(8) dh;
endpackage
import p::*;
module top;
endmodule
