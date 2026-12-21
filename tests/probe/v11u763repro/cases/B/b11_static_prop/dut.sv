package p;
  class lru #(type K=int);
    static int m_hash[K];
    extern static function int f();
  endclass
  function int lru::f();
    int n;
    foreach (m_hash[key]) n++;
    return n;
  endfunction
endpackage
module top;
  int r;
  initial r = p::lru#(int)::f();
endmodule
