package p;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    e_t m;
    int k;
    function void f();
      foreach (m[n]) k++;
    endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
