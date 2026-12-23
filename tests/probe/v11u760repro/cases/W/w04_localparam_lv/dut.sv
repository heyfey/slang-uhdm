package pk;
  virtual class c;
    typedef logic [7:0] t_t;
    localparam t_t L = 1;
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
