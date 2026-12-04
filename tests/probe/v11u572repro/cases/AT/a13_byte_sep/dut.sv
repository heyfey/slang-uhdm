// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter byte P = 6'b11_0011;
  assign o = 1'b0;
endmodule
