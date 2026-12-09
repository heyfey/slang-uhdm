package p;
  typedef logic [3:0] t_t;
endpackage
program prg import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endprogram
module top (input logic s, output logic [3:0] o);
  prg u (.s(s), .o(o));
endmodule
