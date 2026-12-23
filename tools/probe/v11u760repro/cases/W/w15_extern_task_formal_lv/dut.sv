package pk;
  virtual class c;
    typedef logic [7:0] t_t;
    extern task t(t_t x);
  endclass
  task c::t(t_t x);
  endtask
endpackage
module top;
  import pk::*;
  c h;
endmodule
