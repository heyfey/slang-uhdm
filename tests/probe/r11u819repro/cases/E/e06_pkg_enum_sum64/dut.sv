package p;
  typedef enum longint {A = 8'h2 << 56, B = 3} k_e;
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
