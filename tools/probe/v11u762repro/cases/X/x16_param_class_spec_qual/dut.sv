package p;
  class cache #(int W = 1);
    typedef logic [W-1:0] w_t;
    extern function void f(w_t n);
  endclass
  function void cache::f(cache::w_t n);
  endfunction
endpackage
module top;
  p::cache #(4) c;
  initial c = new;
endmodule
