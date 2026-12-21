package p;
  class lru;
    protected int m_hash[int];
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
