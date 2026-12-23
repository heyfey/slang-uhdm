package p;
  class node; int id; endclass
  class c;
    bit m[node];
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
