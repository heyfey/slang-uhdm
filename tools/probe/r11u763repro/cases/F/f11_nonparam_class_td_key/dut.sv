package p;
  class lru;
    typedef int k_t;
    protected int m_hash[k_t];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (m_hash[key]) n++;
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
