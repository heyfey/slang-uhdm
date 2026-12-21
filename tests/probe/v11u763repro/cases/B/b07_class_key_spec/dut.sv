package p;
  class obj;
  endclass
  class lru #(type K=int);
    protected int m_hash[K];
    extern function int f();
  endclass
  function int lru::f();
    int n;
    foreach (m_hash[key]) n++;
    return n;
  endfunction
endpackage
module top;
  p::lru#(p::obj) l;
  initial l = new;
endmodule
