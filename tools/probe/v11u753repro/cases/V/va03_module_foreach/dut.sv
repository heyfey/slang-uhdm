package p;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    e_t m;
  endclass
endpackage
module top;
  import p::*;
  c h;
  int k;
  initial begin
    h = new;
    foreach (h.m[n]) k++;
  end
endmodule
