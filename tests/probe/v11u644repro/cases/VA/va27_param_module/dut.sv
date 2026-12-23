package p;
  typedef logic [3:0] t_t;
endpackage
module m import p::*; #(parameter int K = 0) (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}} ^ K[3:0];
  endfunction
  assign o = f(s);
endmodule
module top (input logic s, output logic [3:0] o, output logic [3:0] o2);
  m #(.K(1)) u1 (.s(s), .o(o));
  m #(.K(2)) u2 (.s(s), .o(o2));
endmodule
