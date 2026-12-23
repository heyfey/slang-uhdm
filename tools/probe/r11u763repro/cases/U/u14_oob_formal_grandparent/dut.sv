package p;
  class gbase;
    typedef int unsigned size_t;
  endclass
  class base extends gbase;
  endclass
  class lru extends base;
    extern function void set(size_t m);
  endclass
  function void lru::set(lru::size_t m);
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
