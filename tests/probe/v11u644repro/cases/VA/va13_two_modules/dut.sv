package p;
  typedef logic [3:0] t_t;
endpackage
module ma import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign o = f(s);
endmodule
module mb import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = {4{~a}};
  endfunction
  assign o = f(s);
endmodule
module top (input logic s, output logic [3:0] o, output logic [3:0] o2);
  ma ua (.s(s), .o(o));
  mb ub (.s(s), .o(o2));
endmodule
