package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
    extern function void f();
  endclass
  function void lru::f();
    lru::size_t m;
  endfunction
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
