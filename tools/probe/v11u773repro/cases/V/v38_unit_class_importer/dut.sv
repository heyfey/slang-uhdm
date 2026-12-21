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
  uc x;
  initial x = new;
endmodule
class uc;
  p::e_t m = p::P;
endclass
