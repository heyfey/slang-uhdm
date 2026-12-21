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
  leaf #(.Q(A1)) u0 ();
  leaf #(.Q(A0)) u1 ();
  c x;
  initial x = new;
endmodule
module leaf;
  import p::*;
  parameter e_t Q = A0;
endmodule
