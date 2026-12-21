package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
  class c;
    extern function new(e_t d);
  endclass
  function c::new(e_t d);
  endfunction
endpackage
module top;
  import p::*;
  c x;
  initial x = new(A0);
endmodule
