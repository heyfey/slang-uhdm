module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: {16'd1, 16'd2}}
) (output logic [31:0] o);
  assign o = P[0][1];
endmodule
