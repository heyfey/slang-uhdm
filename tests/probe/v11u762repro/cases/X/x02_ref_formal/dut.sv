package p;
  class cache;
    typedef int unsigned size_t;
    extern function void f(ref size_t n);
  endclass
  function void cache::f(ref cache::size_t n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
