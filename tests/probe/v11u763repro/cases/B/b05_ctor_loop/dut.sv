package p;
  class lru #(type K=int);
    protected int m_hash[K];
    int n;
    extern function new();
  endclass
  function lru::new();
    foreach (m_hash[key]) n++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
