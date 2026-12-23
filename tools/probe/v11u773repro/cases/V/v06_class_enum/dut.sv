package p;
  class c;
    typedef enum {
      A0,
      A1
    } e_t;
    extern function void f(e_t d);
  endclass
  function void c::f(c::e_t d);
  endfunction
  parameter c::e_t P = c::A1;
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
