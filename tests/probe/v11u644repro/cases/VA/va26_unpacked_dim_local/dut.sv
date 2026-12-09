package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    t_t tmp;
    tmp = {4{a}};
    f = tmp;
  endfunction
  assign o = f(s);
endmodule
