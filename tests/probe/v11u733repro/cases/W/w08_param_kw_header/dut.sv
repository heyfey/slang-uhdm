module dut #(parameter int N = 4) (output int q);
  typedef int t_t [N];
  parameter t_t P = '{1, 2, 3, 4};
  assign q = P[1];
endmodule
