package p;
  class lru #(type K=int);
    protected int m_hash[K];
    function void f();
      int n;
      foreach (m_hash[key]) n++;
    endfunction
  endclass
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
