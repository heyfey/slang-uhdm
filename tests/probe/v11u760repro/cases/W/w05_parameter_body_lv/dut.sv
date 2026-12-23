package pk;
  virtual class c;
    typedef logic [7:0] t_t;
    parameter t_t P = 1;
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
