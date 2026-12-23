package p;
  class base #(type K=int);
    protected int m_hash[K];
  endclass
  class lru #(type K=int) extends base#(K);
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
