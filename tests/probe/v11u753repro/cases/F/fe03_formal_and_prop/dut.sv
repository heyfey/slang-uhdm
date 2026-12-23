package p;
  class node; int id; endclass
  class c;
    typedef bit t_t[$];
    t_t m;
    function void f(input t_t x); endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
