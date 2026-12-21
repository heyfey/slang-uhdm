package up;
  class rb;
    typedef logic [7:0] b_t;
  endclass
  class rt extends rb;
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
