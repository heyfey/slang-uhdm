package p;
  typedef logic [3:0] t_t;
  typedef logic [7:0] w_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o, output logic [7:0] q);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  function automatic w_t g(input logic a);
    g = {8{a}};
  endfunction
  assign o = f(s);
  assign q = g(s);
endmodule
