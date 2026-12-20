package p;
  class node; int id; endclass
  class c;
    typedef bit t_t[$];
    function void f(input t_t x); endfunction
    function void g(input t_t y); endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
