package p;
  parameter int W = 8;
  typedef logic [W-1:0][3:0] t_t;
  parameter t_t D = '0;
  function automatic logic [W-1:0] f(logic [W-1:0] d, t_t s);
    for (int k = 0; k < W; k++) f[k] = d[s[k]];
  endfunction
endpackage
module top (input logic [7:0] a, output logic [7:0] b);
  assign b = p::f(a, p::D);
endmodule
