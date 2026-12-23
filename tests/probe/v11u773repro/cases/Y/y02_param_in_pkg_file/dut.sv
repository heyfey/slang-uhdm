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
  class c2;
    function void g(e_t d2);
    endfunction
  endclass
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
