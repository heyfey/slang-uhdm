// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter byte P = 2'b11;
  parameter byte Q = -P;
  assign o = 1'b0;
endmodule
