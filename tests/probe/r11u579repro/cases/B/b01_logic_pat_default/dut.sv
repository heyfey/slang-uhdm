module dut #(parameter int unsigned K = 16) (output logic [31:0] o);
  localparam logic [2:0][31:0] P = '{default: K};
  assign o = P[1];
endmodule
