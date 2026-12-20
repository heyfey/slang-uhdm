package p;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    int k;
    extern function void f(ref e_t a, input e_t b);
  endclass
  function void c::f(ref e_t a, input e_t b);
    foreach (a[n]) k++;
    foreach (b[n]) k++;
  endfunction
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
