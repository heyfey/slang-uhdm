package pk;
  class rt;
    typedef int q_t[$];
  endclass
  class c;
    extern task t();
  endclass
  task c::t();
    rt::q_t all[$];
  endtask
endpackage
module top;
  pk::c h; initial h = new;
endmodule
