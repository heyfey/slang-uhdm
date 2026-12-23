package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic logic [3:0] g(input logic [3:0] x);
    g = ~x;
  endfunction
  function automatic t_t f(input logic a);
    f = {4{a}};
    f = g(f);
  endfunction
  assign o = f(s);
endmodule
