package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
  endclass
  function int f(lru::size_t m);
    return m;
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
