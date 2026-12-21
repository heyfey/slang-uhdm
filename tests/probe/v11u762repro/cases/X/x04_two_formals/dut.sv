package p;
  class cache;
    typedef int unsigned size_t;
    extern function void f(size_t n, size_t m);
  endclass
  function void cache::f(cache::size_t n, cache::size_t m);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
