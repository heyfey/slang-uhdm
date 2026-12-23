package p;
  class node; int id; endclass
  task automatic t(output int r);
    typedef node q_t[$];
    q_t a;
    r = a.size();
  endtask
endpackage
module top;
  import p::*;
endmodule
