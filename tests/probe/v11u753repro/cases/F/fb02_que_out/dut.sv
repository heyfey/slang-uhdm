package p;
  class node; int id; endclass
  class c;
    typedef bit t_t[$];
    function void f(output t_t x); endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
