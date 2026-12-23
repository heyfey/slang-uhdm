package p;
  parameter int W = 8;
  typedef logic [W-1:0][$clog2(W)-1:0] t_t;
  function automatic logic [W-1:0] f(logic [W-1:0] d, t_t s);
    for (int k = 0; k < W; k++) f[k] = d[s[k]];
  endfunction
endpackage
module top import p::*; (input logic [W-1:0] a, input t_t s, output logic [W-1:0] b);
  assign b = f(a, s);
endmodule
