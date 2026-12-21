package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
endpackage
package q;
  import p::*;
  class c;
    extern function void f(e_t d);
  endclass
  function void c::f(e_t d);
  endfunction
endpackage
module top;
  import p::*;
  import q::*;
  c x;
  initial x = new;
endmodule
