package p;
  typedef logic signed [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = a ? -4'sd1 : 4'sd2;
  endfunction
  assign o = f(s);
endmodule
