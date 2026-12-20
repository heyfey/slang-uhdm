package p;
  class b;
    typedef bit t_t[$];
  endclass
  class c extends b;
    function void f(input t_t x); endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
