package pk;
  class b;
    typedef logic [7:0] t_t;
  endclass
  class c extends b;
    extern task t(t_t x);
  endclass
  task c::t(t_t x);
  endtask
endpackage
module top;
  import pk::*;
  c h;
endmodule
