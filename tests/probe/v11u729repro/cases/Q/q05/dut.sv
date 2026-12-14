module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: {16'b1, 16'b1}}
) (output logic [15:0] o);
  assign o = P[0][1];
endmodule
