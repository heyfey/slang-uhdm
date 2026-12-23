module dut (output int q, output int r);
  typedef int t_t [4];
  localparam t_t P = '{1, 2, 3, 4};
  localparam t_t Q = '{5, 6, 7, 8};
  assign q = P[1];
  assign r = Q[2];
endmodule
