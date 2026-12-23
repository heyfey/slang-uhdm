package p;
  class node; int id; endclass
  class c;
    typedef bit t_t[$];
    extern function void f(input t_t x);
    endclass
    function void c::f(input t_t x); endfunction
    class dummy;
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
