package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
  class c;
    extern function void f(e_t d);
  endclass
  function void c::f(e_t d);
  endfunction
endpackage
module top;
  prog u ();
  import p::*;
  c x;
  initial x = new;
endmodule
program prog;
  import p::*;
  int k = P;
endprogram
