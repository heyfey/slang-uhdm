// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter time unsigned P = 4'hF;
  assign o = 1'b0;
endmodule
