package up;
  class rt;
    typedef logic [7:0] b_t;
  endclass
  rt::b_t bv;
endpackage
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    import up::*;
    logic [7:0] y;
    initial y = bv;
  end
endmodule
