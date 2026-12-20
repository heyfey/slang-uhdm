package p;
  class c;
    int r;
    extern task t();
  endclass
  task c::t();
    typedef int q_t[4];
    q_t q;
    foreach (q[i]) r += q[i];
  endtask
endpackage
module top;
  import p::*;
endmodule
