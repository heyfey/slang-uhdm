package p;
  class node; int id; endclass
  class c;
    typedef enum {A, B} e_t;
    typedef e_t t_t[$];
    function void f(input t_t x); endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
