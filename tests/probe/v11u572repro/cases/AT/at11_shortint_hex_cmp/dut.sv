// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  localparam shortint P = 4'hF;
  assign o = (P == 15);
endmodule
