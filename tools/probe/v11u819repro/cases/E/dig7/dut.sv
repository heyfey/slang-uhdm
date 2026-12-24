package pk;
  typedef enum logic [63:0] {KA = 2'd7 << 3, KB = 1} k_e;
endpackage
package pq;
  import pk::*;
  class C;
    k_e k;
  endclass
endpackage
module top;
  import pq::*;
  C c;
endmodule
