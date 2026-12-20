package p;
  class c #(type T = int);
    typedef T t_t[$];
    function void f(input t_t x); endfunction
  endclass
endpackage
module top;
  import p::*;
  c #(bit) h;
  initial h = new;
endmodule
