module dut #(parameter int unsigned N = 1) (output logic [3:0] q);
  typedef int unsigned t_t [1][3];
  localparam t_t P = '{'{1, 2, 3}};
  assign q = P[0][1];
endmodule
