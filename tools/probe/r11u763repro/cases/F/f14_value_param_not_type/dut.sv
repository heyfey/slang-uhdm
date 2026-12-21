package p;
  class lru #(int W=4);
    protected int m_hash[int];
    protected int fx[W];
    extern function void f();
  endclass
  function void lru::f();
    int n;
    foreach (fx[key]) n++;
  endfunction
endpackage
module top;
  p::lru#(4) l;
  initial l = new;
endmodule
