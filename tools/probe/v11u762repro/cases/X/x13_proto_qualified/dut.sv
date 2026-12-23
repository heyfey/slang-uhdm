package p;
  class cache;
    typedef int unsigned size_t;
    extern function void f(cache::size_t n);
  endclass
  function void cache::f(cache::size_t n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
