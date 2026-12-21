package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
    extern function void set(input size_t m);
  endclass
  function void lru::set(input lru::size_t m);
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
