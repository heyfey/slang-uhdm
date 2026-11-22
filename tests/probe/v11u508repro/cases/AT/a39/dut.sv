package p;
  localparam int a = 3;
  localparam int b = a + 1;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
  function automatic e_t f(input int k);
    return e_t'(k);
  endfunction
endpackage
module top(output logic [3:0] o);
  import p::*;
  localparam e_t C = f(1);
  assign o = C;
endmodule
