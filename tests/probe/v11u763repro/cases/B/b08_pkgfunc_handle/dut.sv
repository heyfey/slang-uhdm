package p;
  class lru #(type K=int);
    int m_hash[K];
  endclass
  function automatic int cnt(lru#(int) o);
    int n;
    foreach (o.m_hash[key]) n++;
    return n;
  endfunction
endpackage
module top;
  int r;
  initial r = p::cnt(null);
endmodule
