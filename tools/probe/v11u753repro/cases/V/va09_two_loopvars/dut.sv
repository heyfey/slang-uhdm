package p;
  class c;
    typedef bit e_t[4][2];
    e_t m;
    int k;
    extern function void f();
  endclass
  function void c::f();
    foreach (m[i, j]) k++;
  endfunction
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
