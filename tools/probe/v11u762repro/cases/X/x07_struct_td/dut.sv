package p;
  class cache;
    typedef struct packed {int a;} s_t;
    extern function void f(s_t n);
  endclass
  function void cache::f(cache::s_t n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
