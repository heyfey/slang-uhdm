package p;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    e_t m;
    int k;
    extern task f();
  endclass
  task c::f();
    foreach (m[n]) k++;
  endtask
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
