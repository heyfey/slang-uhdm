package p;
  typedef logic [3:0] t_t;
endpackage
package r;
  typedef logic [1:0] u_t;
endpackage
module top import p::*, r::*; (input logic s, output logic [3:0] o, output logic [1:0] o2);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  function automatic u_t h(input logic a);
    h = {2{a}};
  endfunction
  assign o = f(s);
  assign o2 = h(s);
endmodule
