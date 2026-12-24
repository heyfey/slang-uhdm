package p;
  typedef enum int {A = 1 << 3, B = 3} k_e;
endpackage
package q;
  import p::*;
  class D;
    k_e k;
  endclass
endpackage
module top;
  import q::*;
  D d;
endmodule
