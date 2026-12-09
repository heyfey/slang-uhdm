package p;
  typedef logic [3:0] t_t;
  typedef t_t t2_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t2_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
