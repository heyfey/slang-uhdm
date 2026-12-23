package p;
  class base;
  endclass
  class lru extends base;
    typedef int unsigned size_t;
    extern function void set(size_t m);
  endclass
  function void lru::set(lru::size_t m);
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
