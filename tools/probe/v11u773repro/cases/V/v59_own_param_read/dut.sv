package p;
  typedef enum {
    A0,
    A1
  } e_t;
  class c;
    extern function void f(e_t d);
  endclass
  function void c::f(e_t d);
  endfunction
endpackage
module top;
  import p::*;
  parameter e_t Q = A0;
  e_t v = Q;
  c x;
  initial x = new;
endmodule
