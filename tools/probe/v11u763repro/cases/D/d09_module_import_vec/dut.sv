package up;
  class rt;
    typedef logic [7:0] b_t;
  endclass
  rt::b_t bv;
endpackage
module top;
  import up::*;
  logic [7:0] y;
  initial y = bv;
endmodule
