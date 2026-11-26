module dut #(parameter int unsigned S = 3) (output int unsigned o0, o3);
  int unsigned P [4];
  assign P = '{(S + 0), (S + 1), (S + 2), (S + 3)};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
