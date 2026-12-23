package p;
  class cache;
    typedef int unsigned size_t;
    extern function size_t f(size_t n);
  endclass
  function cache::size_t cache::f(cache::size_t n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
