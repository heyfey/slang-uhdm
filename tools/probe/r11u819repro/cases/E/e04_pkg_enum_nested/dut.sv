package p;
  typedef enum logic [10:0] {A = (8'h2 << 3) + 8'h1, B = 3} k_e;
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
