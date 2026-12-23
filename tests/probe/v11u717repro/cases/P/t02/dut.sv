package p;
  parameter int W = 8;
  typedef logic [$clog2(W)-1:0] t_t;
  function automatic logic f(logic [2:0] s);
    return s[0];
  endfunction
endpackage
module top (input p::t_t s, output logic b);
  assign b = p::f(s);
endmodule
