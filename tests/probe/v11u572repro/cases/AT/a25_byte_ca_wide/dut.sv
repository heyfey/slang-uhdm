// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic [15:0] o);
  parameter byte P = 4'b1001;
  assign o = P;
endmodule
