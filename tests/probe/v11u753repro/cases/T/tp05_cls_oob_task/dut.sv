package p;
  class c;
    int x;
    extern task t();
  endclass
  task c::t();
    typedef bit q_t[$];
    x = 1;
  endtask
endpackage
module top;
endmodule
