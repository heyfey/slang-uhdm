package p;
  typedef logic [3:0] t_t;
endpackage
import p::*;
module top (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
