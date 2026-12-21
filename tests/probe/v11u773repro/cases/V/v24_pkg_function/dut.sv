package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
  class c;
    int k;
  endclass
  function void f(e_t d);
  endfunction
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
