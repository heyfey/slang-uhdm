package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  t_t v [2];
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign v[0] = f(s);
  assign v[1] = ~v[0];
  assign o = v[1];
endmodule
