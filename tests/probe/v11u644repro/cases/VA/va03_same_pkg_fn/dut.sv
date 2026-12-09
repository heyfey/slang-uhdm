package p;
  typedef logic [3:0] t_t;
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  assign o = f(s);
endmodule
