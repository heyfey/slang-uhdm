package pk;
  class b;
    typedef int t_t;
  endclass
  class c extends b;
    typedef logic [7:0] t_t;
    t_t a;
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
