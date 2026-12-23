package p;
  class lru #(type K=int);
    protected K m_q[$];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (m_q[i]) n++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
