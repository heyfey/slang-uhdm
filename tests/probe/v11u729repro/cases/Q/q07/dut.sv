module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: {16'b0, 16'b1}}
) (output logic [31:0] o, output logic [31:0] o2);
  assign o = P[0][1];
  assign o2 = P[1][0];
endmodule
