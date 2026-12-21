package p;
  class lru #(type K=int);
    typedef K key_t;
    protected int m_hash[key_t];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (m_hash[key]) n++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
