package pk;
  virtual class c;
    typedef logic [7:0] t_t;
    task t(t_t x);
    endtask
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
