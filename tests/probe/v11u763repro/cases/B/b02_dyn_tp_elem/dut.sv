package p;
  class lru #(type K=int);
    protected K m_d[];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (m_d[i]) n++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
