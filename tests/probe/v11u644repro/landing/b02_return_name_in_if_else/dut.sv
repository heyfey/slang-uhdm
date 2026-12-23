package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    if (a) f = 4'd3; else f = 4'd5;
  endfunction
  assign o = f(s);
endmodule
