package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [7:0] o);
  function automatic t_t [1:0] f(input logic a);
    f = {8{a}};
  endfunction
  assign o = f(s);
endmodule
