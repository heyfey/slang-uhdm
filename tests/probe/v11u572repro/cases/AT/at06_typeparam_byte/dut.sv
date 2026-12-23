// v11u572 § atomTypedLitElabAdjust572: attack case
module dut #(parameter type T = byte) (output logic o);
  parameter T P = 2'b11;
  assign o = 1'b0;
endmodule
