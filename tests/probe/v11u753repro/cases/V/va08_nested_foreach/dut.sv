package p;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    e_t m;
    e_t o;
    int k;
    extern function void f();
  endclass
  function void c::f();
    foreach (m[n]) foreach (o[q]) k++;
  endfunction
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
