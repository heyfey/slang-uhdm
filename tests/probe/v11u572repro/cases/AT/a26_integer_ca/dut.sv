// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output integer o);
  parameter integer P = 4'hC;
  assign o = P;
endmodule
