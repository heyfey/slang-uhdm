module dut (output int q);
  typedef int t_t [4];
  parameter t_t P = '{1, 2, 3, 4};
  assign q = P[1];
endmodule
