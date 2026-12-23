package p;
  typedef logic [3:0] t_t;
endpackage
module sub import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
module top (input logic s, output logic [3:0] o, output logic [3:0] q);
  sub u0 (.s(s), .o(o));
  sub u1 (.s(~s), .o(q));
endmodule
