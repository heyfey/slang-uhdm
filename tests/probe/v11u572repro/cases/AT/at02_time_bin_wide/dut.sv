// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  localparam time P = 8'b1010_0101;
  assign o = 1'b0;
endmodule
