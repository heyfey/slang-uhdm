package p;
  typedef logic [3:0] t_t;
endpackage
package r;
  import p::t_t;
  export p::t_t;
endpackage
package q;
  import r::*;
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
endpackage
module top (input logic s, output logic [3:0] o);
  assign o = q::f(s);
endmodule
