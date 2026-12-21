package p;
  class lru #(type K=int, type J=int);
    protected int m_a[K];
    protected int m_b[J];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (m_a[ka])
      foreach (m_b[kb]) n++;
  endfunction
endpackage
module top;
  p::lru#(int, int) l;
  initial l = new;
endmodule
