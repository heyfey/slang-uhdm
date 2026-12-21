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
  if (1) begin : g
    leaf u ();
  end
  import p::*;
  c x;
  initial x = new;
endmodule
module leaf;
  import p::*;
  parameter e_t Q = A0;
endmodule
