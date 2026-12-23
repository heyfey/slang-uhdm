package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
  class c;
    extern function void f(e_t d);
  endclass
  class c2;
    extern function void g(int k, e_t d);
  endclass
  function void c2::g(int k, e_t d);
  endfunction
  function void c::f(e_t d);
  endfunction
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
