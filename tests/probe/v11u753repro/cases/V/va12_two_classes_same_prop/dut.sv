package p;
  class node; int id; endclass
  class a;
    typedef bit e_t[node];
    e_t m;
    int k;
    extern function void f();
  endclass
  function void a::f();
    foreach (m[n]) k++;
  endfunction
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
  a g;
  c h;
  initial begin g = new; h = new; end
endmodule
