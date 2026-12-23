package p;
  class c #(int W = 1);
    typedef bit t_t[$];
    function void f(input t_t x); endfunction
  endclass
endpackage
module top;
  import p::*;
  c #(2) h;
  initial h = new;
endmodule
