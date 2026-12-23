package p;
  localparam int W = 4;
  typedef logic [W-1:0] t_t;
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
endpackage
module top (input logic s, output logic [3:0] o);
  assign o = p::f(s);
endmodule
