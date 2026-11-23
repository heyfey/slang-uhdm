module top #(parameter int unsigned W = 4) (input logic [W-1:0] d, output logic [W-1:0] q);
  typedef int unsigned perm_t [W];
  perm_t Perm;
  always_comb for (int i = 0; i < W; i++) Perm[i] = (i + 1) % W;
  always_comb for (int i = 0; i < W; i++) q[i] = d[Perm[i]];
endmodule
