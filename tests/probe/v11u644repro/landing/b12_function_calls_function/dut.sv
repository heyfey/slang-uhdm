package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t g(input logic a);
    g = {4{a}};
  endfunction
  function automatic t_t f(input logic a);
    f = g(~a);
  endfunction
  assign o = f(s);
endmodule
