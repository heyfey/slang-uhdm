package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter int W = $bits(e_t);
  class c;
    extern function void f(e_t d);
  endclass
  function void c::f(e_t d);
  endfunction
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
