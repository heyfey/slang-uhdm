package p;
  class cache;
    typedef enum {A, B} e_t;
    extern function void f(e_t n);
  endclass
  function void cache::f(cache::e_t n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
