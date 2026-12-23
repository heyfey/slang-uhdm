package p;
  task automatic t(output int r);
    typedef int q_t[];
    q_t q;
    foreach (q[i]) r += q[i];
  endtask
endpackage
module top;
  import p::*;
endmodule
