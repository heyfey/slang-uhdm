module dut #(parameter int unsigned W = 4, parameter int unsigned S = 3) (output int unsigned o0, o3);
  typedef int unsigned t_t [W];
  t_t P;
  assign P = '{(S % W), ((S + 1) % W), ((S + 2) % W), ((S + 3) % W)};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
