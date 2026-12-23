module dut #(
  parameter integer P [1:0][0:1] = '{default: 0}
) (output logic [31:0] o);
  assign o = P[0][1];
endmodule
