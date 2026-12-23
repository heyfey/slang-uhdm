package p;
  typedef logic [0:3] t_t;
endpackage
module top import p::*; (input logic s, output logic [0:3] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
