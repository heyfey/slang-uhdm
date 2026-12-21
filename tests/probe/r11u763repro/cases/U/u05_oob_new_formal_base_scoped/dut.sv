package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
    extern function new(size_t max_size = 256);
  endclass
  function lru::new(base::size_t max_size = 256);
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
