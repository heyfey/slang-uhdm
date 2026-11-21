// v11u502 VA: a paren-less in-body class method with class-handle, string queue, static array and enum locals.
package p;
  typedef enum { A, B } e_t;
  class Item; int v; endclass
  class C;
    int n;
    function void m;
      Item it;
      Item its [$];
      string names [$];
      static int cnt [2];
      e_t ek [int];
      it = new; its.push_back(it); names.push_back("a"); cnt[0]++; ek[1] = B;
      n = its.size() + names.size() + cnt[0] + ek.num();
    endfunction
  endclass
endpackage
module top;
  import p::*;
  C c;
  initial begin c = new; c.m(); end
endmodule
