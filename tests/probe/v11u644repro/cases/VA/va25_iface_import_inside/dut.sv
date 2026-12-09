package p;
  typedef logic [3:0] t_t;
endpackage
interface ifc;
  import p::*;
  logic [3:0] v;
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
endinterface
module top (input logic s, output logic [3:0] o);
  ifc u();
  assign o = u.f(s);
endmodule
