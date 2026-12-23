package p;
  typedef logic [3:0] t_t;
endpackage
package q;
  import p::*;
  function automatic p::t_t f(input logic a);
    f = {4{a}};
  endfunction
endpackage
module top (input logic s, output logic [3:0] o);
  assign o = q::f(s);
endmodule
