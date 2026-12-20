package p;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    e_t m;
    bit o[node];
    int k;
    extern function void f();
  endclass
  function void c::f();
    foreach (m[n]) k++;
    foreach (o[n]) k++;
  endfunction
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
