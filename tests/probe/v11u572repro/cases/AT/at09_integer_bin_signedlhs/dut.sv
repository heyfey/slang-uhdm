// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output integer o);
  parameter integer P = 4'b1001;
  assign o = P;
endmodule
