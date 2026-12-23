package p;
  class node; int id; endclass
  class b;
    typedef bit e_t[node];
    e_t m;
    int k;
  endclass
  class c extends b;
    extern function void f();
  endclass
  function void c::f();
    foreach (m[n]) k++;
  endfunction
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
