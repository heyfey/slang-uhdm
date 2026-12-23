package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
  class c;
    extern function e_t f(int d);
  endclass
  function e_t c::f(int d);
    return A0;
  endfunction
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
