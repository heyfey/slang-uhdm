package p;
  class cache;
    typedef int unsigned size_t;
    extern function void f(size_t n);
  endclass
  function void cache::f(p::cache::size_t n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
