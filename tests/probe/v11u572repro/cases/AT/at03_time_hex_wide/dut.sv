// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter time P = 12'hABC;
  assign o = 1'b0;
endmodule
