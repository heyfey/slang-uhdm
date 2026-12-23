package p;
  typedef int K;
  class lru;
    protected int m_hash[K];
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
