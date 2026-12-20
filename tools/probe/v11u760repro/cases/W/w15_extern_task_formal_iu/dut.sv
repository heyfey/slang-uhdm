package pk;
  virtual class c;
    typedef int unsigned t_t;
    extern task t(t_t x);
  endclass
  task c::t(t_t x);
  endtask
endpackage
module top;
  import pk::*;
  c h;
endmodule
