package pk;
  interface class c;
    typedef logic [7:0] t_t;
    pure virtual function t_t f();
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
