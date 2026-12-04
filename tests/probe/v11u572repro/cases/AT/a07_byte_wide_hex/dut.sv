// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter byte P = 12'habc;
  assign o = 1'b0;
endmodule
