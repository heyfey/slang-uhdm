package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o, output logic [3:0] q);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  function automatic p::t_t g(input logic a);
    g = {4{~a}};
  endfunction
  assign o = f(s);
  assign q = g(s);
endmodule
