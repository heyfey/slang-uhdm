package p;
  typedef logic [3:0] t_t;
endpackage
module c import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
module top (input logic s, output logic [7:0] o);
  c u0 (s, o[3:0]);
  c u1 (s, o[7:4]);
endmodule
