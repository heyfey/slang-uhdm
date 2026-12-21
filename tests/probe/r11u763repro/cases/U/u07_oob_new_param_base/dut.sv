package p;
  virtual class base #(type K=int, type V=int);
    typedef int unsigned size_t;
  endclass
  class lru #(type K=int, type V=int) extends base#(K,V);
    extern function new(string name="l", size_t max_size = 256);
  endclass
  function lru::new(string name="l", lru::size_t max_size = 256);
  endfunction
endpackage
module top;
  p::lru#(int,int) l;
  initial l = new;
endmodule
