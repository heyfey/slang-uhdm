package p;
  class lru #(type K=int);
    protected int m_hash[K];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (this.m_hash[key]) n++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
