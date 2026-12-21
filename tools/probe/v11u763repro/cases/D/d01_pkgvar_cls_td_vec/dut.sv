package up;
  class rt;
    typedef logic [7:0] b_t;
  endclass
  rt::b_t bv;
endpackage
package ap;
  import up::*;
  int x;
endpackage
module top;
  int y;
  initial y = ap::x;
endmodule
