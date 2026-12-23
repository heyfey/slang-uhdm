package p;
  class base;
  endclass
  class lru extends base;
    typedef int unsigned size_t;
    extern function new(size_t max_size = 256);
  endclass
  function lru::new(lru::size_t max_size = 256);
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
