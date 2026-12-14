module dut #(
  parameter int P [1:0][0:1] = '{default: -1}
) (output logic [31:0] o);
  assign o = P[0][1];
endmodule
