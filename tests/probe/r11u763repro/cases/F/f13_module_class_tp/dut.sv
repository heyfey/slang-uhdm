module top;
  class lru #(type K=int);
    protected int m_hash[K];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (m_hash[key]) n++;
  endfunction
  lru#(int) l;
  initial l = new;
endmodule
