module dut (output logic signed [7:0] q);
  typedef logic signed [7:0] t_t [4];
  localparam t_t P = '{1, -2, 3, 4};
  assign q = P[1];
endmodule
