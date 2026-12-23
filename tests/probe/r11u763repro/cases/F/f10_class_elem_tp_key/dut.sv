package p;
  class node #(type K=int);
    K k;
  endclass
  class lru #(type K=int);
    typedef node#(K) node_type;
    protected node_type m_hash[K];
    extern function int f();
  endclass
  function int lru::f();
    foreach (m_hash[key]) f++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
