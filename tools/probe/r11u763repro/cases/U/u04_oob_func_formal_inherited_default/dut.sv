package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
    extern function void set(size_t m = 4);
  endclass
  function void lru::set(lru::size_t m = 4);
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
