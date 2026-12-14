module dut #(
  parameter int unsigned P [1:0][0:1][0:2] = '{default: 0}
) (output logic [31:0] o);
  assign o = P[0][1][2];
endmodule
