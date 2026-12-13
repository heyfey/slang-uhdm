package p;
  parameter int W = 8;
  typedef logic [$clog2(W)-1:0] t_t;
  function automatic logic f(t_t s, t_t u);
    return s[0] ^ u[0];
  endfunction
  function automatic logic h(t_t s);
    return s[1];
  endfunction
endpackage
module top (input logic [2:0] s, output logic b, output logic c);
  assign b = p::f(s, s);
  assign c = p::h(s);
endmodule
