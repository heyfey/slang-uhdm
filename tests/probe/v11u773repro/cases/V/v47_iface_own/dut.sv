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
  ifc i0 ();
  import p::*;
  c x;
  initial x = new;
endmodule
interface ifc;
  import p::*;
  parameter e_t IP = A1;
endinterface
