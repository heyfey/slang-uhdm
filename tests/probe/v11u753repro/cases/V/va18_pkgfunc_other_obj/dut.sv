package p;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    e_t m;
  endclass
  function automatic int f(c x);
    int k;
    foreach (x.m[n]) k++;
    return k;
  endfunction
endpackage
module top;
  import p::*;
endmodule
