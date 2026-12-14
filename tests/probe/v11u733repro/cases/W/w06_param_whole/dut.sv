module dut (output int q [4]);
  typedef int t_t [4];
  localparam t_t P = '{1, 2, 3, 4};
  assign q = P;
endmodule
