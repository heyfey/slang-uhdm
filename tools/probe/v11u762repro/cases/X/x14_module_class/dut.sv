module top;
  class cache;
    typedef int unsigned size_t;
    extern function void f(size_t n);
  endclass
  function void cache::f(cache::size_t n);
  endfunction
  cache c;
  initial c = new;
endmodule
