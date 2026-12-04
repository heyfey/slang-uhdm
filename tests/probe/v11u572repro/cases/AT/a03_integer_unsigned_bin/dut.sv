// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter integer unsigned P = 3'b101;
  assign o = 1'b0;
endmodule
