module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: 8'b101}
) (output logic [47:0] o);
  assign o = P[0][1];
endmodule
