package up;
  class rt;
  endclass
  typedef logic [7:0] b_t;
  b_t bv;
endpackage
package ap;
  import up::*;
  int x;
endpackage
module top;
  int y;
  initial y = ap::x;
endmodule
