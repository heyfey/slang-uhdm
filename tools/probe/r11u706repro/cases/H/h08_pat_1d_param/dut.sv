module dut #(parameter int unsigned N = 1) (output logic [3:0] q);
  typedef int unsigned t_t [N];
  localparam t_t P = '{default: 5};
  assign q = P[0];
endmodule
