package p;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    e_t m;
    int k;
    extern function void f();
    extern function void g();
  endclass
  function void c::f();
    foreach (m[n]) k++;
  endfunction
  function void c::g();
    foreach (m[n]) k--;
  endfunction
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
