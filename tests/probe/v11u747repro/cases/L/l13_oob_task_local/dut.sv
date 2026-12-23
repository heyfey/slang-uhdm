package p;
  class c;
    typedef int q_t[$];
    extern task t();
  endclass
  task c::t();
    q_t loc;
    loc.push_back(1);
  endtask
endpackage
module top; endmodule
