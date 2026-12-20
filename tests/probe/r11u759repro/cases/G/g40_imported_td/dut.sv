package q;
  typedef bit [1:0] m_t;
endpackage
package p;
  import q::*;
  class c;
    localparam m_t D = 2'b01;
  endclass
endpackage
module top;
endmodule
