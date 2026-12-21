package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
  class c;
    extern function void f();
  endclass
  function void c::f();
    e_t l;
  endfunction
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
