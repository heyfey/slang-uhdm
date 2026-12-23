package p;
  typedef enum {
    A0,
    A1
  } e_t;
  class c;
    function void f(e_t d);
    endfunction
  endclass
endpackage
module top;
  import p::*;
  parameter e_t Q = A0;
  c x;
  initial x = new;
endmodule
