package p;
  typedef logic t_t;
endpackage
module top import p::*; (input logic s, output logic o);
  function automatic t_t f(input logic a);
    f = ~a;
  endfunction
  assign o = f(s);
endmodule
