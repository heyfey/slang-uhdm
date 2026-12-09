package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic [3:0] s, output logic [3:0] o);
  function automatic t_t f(input t_t a);
    f = ~a;
  endfunction
  assign o = f(s);
endmodule
