package p;
  class node; int id; endclass
  class c;
    typedef bit signed [3:0] t_t[int];
    function void f(input t_t x); endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
