package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
    extern function new(size_t max_size);
  endclass
  function lru::new(lru::size_t max_size);
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new(3);
endmodule
