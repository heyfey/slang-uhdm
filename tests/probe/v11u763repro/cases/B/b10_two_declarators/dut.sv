package p;
  class lru #(type K=int);
    protected int m_a[K], m_b[K];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (m_b[key]) n++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
