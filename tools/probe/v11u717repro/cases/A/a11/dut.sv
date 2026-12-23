package p;
  parameter int W = 8;
  localparam int LW = W * 2;
  typedef logic [$clog2(W)-1:0] t_t;
  function automatic logic f(t_t s);
    return s[0];
  endfunction
endpackage
module top import p::*; (input t_t s, output logic b);
  t_t q;
  assign q = s;
  assign b = f(q);
endmodule
