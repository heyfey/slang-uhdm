package p;
  parameter int W = 8;
  localparam int LW = W * 2;
  typedef logic [$clog2(W)-1:0] t_t;
  typedef t_t u_t;
  function automatic logic f(u_t s);
    return s[0];
  endfunction
endpackage
module top (input logic [2:0] s, output logic b);
  assign b = p::f(s);
endmodule
