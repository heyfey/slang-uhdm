package p;
  typedef enum {
    A0,
    A1
  } e_t;
  typedef enum {
    B0,
    B1
  } f_t;
  parameter e_t P = A1;
  parameter f_t Q = B1;
  class c;
    extern function void f(e_t d, f_t g);
  endclass
  function void c::f(e_t d, f_t g);
  endfunction
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
