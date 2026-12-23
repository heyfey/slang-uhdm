package pk;
  typedef int unsigned t_t [1][3];
endpackage
module dut #(parameter int unsigned N = 1) (output logic [3:0] q);
  localparam pk::t_t P = '{'{1, 2, 3}};
  assign q = P[0][1];
endmodule
