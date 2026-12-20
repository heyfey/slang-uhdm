package p;
  class c;
    typedef int e_t[];
    e_t m;
    int k;
    extern function void f();
  endclass
  function void c::f();
    foreach (m[i]) k += m[i];
  endfunction
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
