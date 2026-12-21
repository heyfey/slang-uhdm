package p;
  typedef enum {
    A0,
    A1
  } e_t;
  typedef struct packed {
    e_t m;
  } s_t;
  parameter s_t S = '0;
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
