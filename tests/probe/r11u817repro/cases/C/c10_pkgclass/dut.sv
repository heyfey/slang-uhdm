package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  class C;
    int x;
  endclass
endpackage
import p::K;
module top; q::C c; endmodule
