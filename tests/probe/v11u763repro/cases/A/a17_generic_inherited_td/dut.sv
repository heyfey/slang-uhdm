package p;
  class base #(type K = int);
    typedef int unsigned size_t;
  endclass
  class lru #(type K = int) extends base #(K);
    extern function new(lru::size_t max_size = 4);
  endclass
  function lru::new(lru::size_t max_size = 4);
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
