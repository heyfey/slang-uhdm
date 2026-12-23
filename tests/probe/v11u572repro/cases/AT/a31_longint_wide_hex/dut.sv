// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter longint P = 64'hFFFF_0000_1234_5678;
  assign o = 1'b0;
endmodule
