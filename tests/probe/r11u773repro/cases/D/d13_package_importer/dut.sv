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
package q;
  import p::*;
  parameter e_t R = A0;
endpackage
module top;
  import q::*;
  import p::*;
  c x;
  initial x = new;
endmodule
