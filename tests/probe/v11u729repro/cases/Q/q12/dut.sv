module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: 16'hA5}
) (output logic [63:0] o);
  assign o = P[0][1];
endmodule
