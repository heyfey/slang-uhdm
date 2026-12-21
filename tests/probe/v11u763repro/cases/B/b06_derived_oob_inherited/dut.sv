package p;
  class lru #(type K=int);
    protected int m_hash[K];
  endclass
  class dlru extends lru #(string);
    extern function int f();
  endclass
  function int dlru::f();
    int n;
    foreach (m_hash[key]) n++;
    return n;
  endfunction
endpackage
module top;
  p::dlru l;
  initial l = new;
endmodule
