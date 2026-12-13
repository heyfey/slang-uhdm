package p;
  parameter int W = 8;
  localparam int LW = W * 2;
  typedef logic [$clog2(LW)-1:0] t_t;
  function automatic logic f(t_t s);
    return s[0];
  endfunction
endpackage
module top (input logic [2:0] s, output logic b);
  assign b = p::f(s);
endmodule
