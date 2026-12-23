package p;
  class b;
    typedef bit t_t[$];
  endclass
  class c;
    function void f(input b::t_t x); endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
