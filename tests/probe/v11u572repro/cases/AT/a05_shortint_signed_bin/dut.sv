// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter shortint signed P = 4'b1010;
  assign o = 1'b0;
endmodule
