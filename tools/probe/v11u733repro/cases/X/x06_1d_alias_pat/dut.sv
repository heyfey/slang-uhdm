module dut #(parameter int unsigned N = 2, parameter int unsigned W = 3)
  (output logic [7:0] o);
  typedef int unsigned tab_t [W];
  typedef tab_t alias_t;
  localparam alias_t A = '{1, 2, 3};
  assign o = A[2];
endmodule
