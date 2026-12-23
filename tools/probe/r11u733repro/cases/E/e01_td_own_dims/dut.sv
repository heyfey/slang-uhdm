module dut (output int q);
  typedef int t_t [4];
  localparam t_t P [2] = '{'{1, 2, 3, 4}, '{5, 6, 7, 8}};
  assign q = P[1][2];
endmodule
