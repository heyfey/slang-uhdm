module dut (output int unsigned o0, o3);
  typedef int unsigned t_t [4];
  t_t P;
  assign P = '{1, 2, 3, 4};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
