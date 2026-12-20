package pk;
  class c;
    typedef logic [7:0] t_t;
    t_t a;
  endclass
  class d;
    typedef int t_t;
    t_t a;
  endclass
endpackage
module top;
  import pk::*;
  c h;
  d g;
endmodule
