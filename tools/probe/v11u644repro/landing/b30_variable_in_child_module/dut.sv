package p;
  typedef logic [3:0] t_t;
endpackage
module sub import p::*; (input logic [3:0] i, output logic [3:0] o);
  t_t v;
  assign v = ~i;
  assign o = v;
endmodule
module top import p::*; (input logic s, output logic [3:0] o);
  logic [3:0] w;
  function automatic t_t f(input logic a);
    f = {4{a}};
  endfunction
  assign w = f(s);
  sub u (.i(w), .o(o));
endmodule
