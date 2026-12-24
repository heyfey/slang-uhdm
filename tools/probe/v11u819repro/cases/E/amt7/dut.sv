package pk;
  typedef enum logic [10:0] {KA = 4'd1 << 2'd7, KB = 1} k_e;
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
