package pk;
  virtual class c;
    typedef logic [7:0] t_t;
    const t_t a = 1;
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
