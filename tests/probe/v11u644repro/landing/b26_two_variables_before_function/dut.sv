package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  t_t v;
  t_t u;
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign v = f(s);
  assign u = ~v;
  assign o = u;
endmodule
