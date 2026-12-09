package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    t_t v;
    v = {4{a}};
    f = v;
  endfunction
  assign o = f(s);
endmodule
