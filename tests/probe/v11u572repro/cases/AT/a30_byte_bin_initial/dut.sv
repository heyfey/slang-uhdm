// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output byte o);
  parameter byte P = 3'b011;
  byte v;
  initial v = P;
  assign o = v;
endmodule
