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
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam e_t Q = A0;
    localparam logic [3:0] W = 4'b1;
    localparam int U = 'h1;
  end
  c x;
  initial x = new;
endmodule
