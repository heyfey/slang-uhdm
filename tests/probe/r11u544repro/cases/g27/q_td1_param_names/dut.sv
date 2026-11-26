module dut #(parameter int unsigned A = 3, parameter int unsigned B = 4) (output int unsigned o0, o3);
  typedef int unsigned t_t [4];
  t_t P;
  assign P = '{A, B, A, B};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
