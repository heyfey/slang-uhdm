package p;
  class c;
    int r;
    task t();
      typedef int q_t[string];
      q_t q;
      foreach (q[s]) r += q[s];
    endtask
  endclass
endpackage
module top;
  import p::*;
endmodule
