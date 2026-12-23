package pk;
  virtual class c;
    typedef int unsigned t_t;
    localparam t_t L = 1;
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
