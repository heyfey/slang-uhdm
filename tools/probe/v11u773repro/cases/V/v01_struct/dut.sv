package p;
  typedef struct packed {
    bit a;
    bit b;
  } e_t;
  parameter e_t P = 2'b01;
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
