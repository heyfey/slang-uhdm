package p;
  class node; int id; endclass
  class c #(int W = 1);
    typedef bit e_t[node];
    e_t m;
    int k;
    extern function void f();
  endclass
  function void c::f();
    foreach (m[n]) k++;
  endfunction
endpackage
module top;
  import p::*;
  c #(2) h;
  initial h = new;
endmodule
