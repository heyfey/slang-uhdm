package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
    extern function size_t get();
  endclass
  function lru::size_t lru::get();
    return 3;
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
