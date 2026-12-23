module dut #(
  parameter int P [2][2] = '{default: 7}
) (output logic [31:0] o);
  assign o = P[0][1];
endmodule
