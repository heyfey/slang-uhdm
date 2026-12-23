package p;
  parameter int W = 8;
  typedef logic [W-1:0][$clog2(W)-1:0] t_t;
  function automatic logic f(t_t s);
    return s[0][0];
  endfunction
endpackage
module top import p::*; (input t_t s, output logic b);
  assign b = f(s);
endmodule
