module dut (output int q);
  typedef logic [7:0] b_t;
  typedef logic [7:0] t_t [3];
  localparam t_t P = '{1, 2, 3};
  assign q = P[1];
endmodule
