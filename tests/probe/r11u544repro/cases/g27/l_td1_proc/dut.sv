module dut #(parameter int unsigned S = 3) (output int unsigned o0, o3);
  typedef int unsigned t_t [4];
  t_t P;
  always_comb P = '{(S + 0), (S + 1), (S + 2), (S + 3)};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
