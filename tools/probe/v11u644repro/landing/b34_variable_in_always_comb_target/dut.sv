package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  t_t v;
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  always_comb v = f(s);
  assign o = v;
endmodule
