package p;
  class cache;
    typedef int unsigned size_t;
    extern function void f(size_t n = 5);
  endclass
  function void cache::f(cache::size_t n = 5);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
