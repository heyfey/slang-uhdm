module dut #(parameter int unsigned S = 3) (input int unsigned x, output int unsigned o0, o3);
  typedef int unsigned t_t [4];
  t_t P;
  assign P = '{(S + 0), x, (S + 2), (S + 3)};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
