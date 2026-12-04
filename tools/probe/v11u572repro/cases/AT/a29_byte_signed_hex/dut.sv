// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter byte P = 4'shA;
  assign o = 1'b0;
endmodule
