package p;
  class c;
    typedef bit e_t[string];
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
  c h;
  initial h = new;
endmodule
