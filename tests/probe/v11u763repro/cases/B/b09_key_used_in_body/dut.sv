package p;
  class lru #(type K=int);
    protected int m_hash[K];
    extern function int f();
  endclass
  function int lru::f();
    int n;
    foreach (m_hash[key]) n += m_hash[key];
    return n;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
