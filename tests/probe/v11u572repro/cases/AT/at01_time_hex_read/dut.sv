// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic [63:0] o);
  parameter time P = 4'h5;
  assign o = P;
endmodule
