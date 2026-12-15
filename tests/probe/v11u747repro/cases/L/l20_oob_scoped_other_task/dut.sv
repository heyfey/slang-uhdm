package p;
  class c;
    typedef int q_t[2];
  endclass
  class d;
    extern task t();
  endclass
  task d::t();
    c::q_t loc;
    loc[0] = 1;
  endtask
endpackage
module top; endmodule
