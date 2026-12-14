module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: 32'd3}
) (output logic [31:0] o, output logic [31:0] o2);
  assign o = P[0][1];
  assign o2 = P[1][0];
endmodule
