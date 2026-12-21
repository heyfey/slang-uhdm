package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class lru extends base;
    function void set(lru::size_t m);
    endfunction
  endclass
endpackage
module top;
  p::lru l;
  initial l = new;
endmodule
