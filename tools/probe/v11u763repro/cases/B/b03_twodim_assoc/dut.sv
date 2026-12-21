package p;
  class lru #(type K=int);
    protected int m_hash[K][string];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (m_hash[key, s]) n++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
