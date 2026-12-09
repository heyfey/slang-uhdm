package p;
  typedef logic [3:0] t_t;
endpackage
package q;
  import p::t_t;
endpackage
package r;
  import p::t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
