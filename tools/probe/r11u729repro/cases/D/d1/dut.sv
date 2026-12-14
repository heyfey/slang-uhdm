module dut #(
  parameter int unsigned P [1:0] = '{default: 0}
) (output logic [31:0] o);
  assign o = P[0];
endmodule
