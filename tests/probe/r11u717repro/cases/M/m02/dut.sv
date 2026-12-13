package p;
  parameter int W = 8;
  typedef logic [$clog2(W)-1:0] t_t;
  function automatic logic f(t_t s);
    return s[0];
  endfunction
endpackage
module sub (input logic [2:0] s, output logic b);
  assign b = p::f(s);
endmodule
module top (input logic [2:0] s, output logic [2:0] b);
  sub u0 (.s(s), .b(b[0]));
  sub u1 (.s(~s), .b(b[1]));
  sub u2 (.s(s ^ 3'd5), .b(b[2]));
endmodule
