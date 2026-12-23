package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  if (1) begin : g
    t_t v;
    assign v = f(s);
  end
  assign o = g.v;
endmodule
