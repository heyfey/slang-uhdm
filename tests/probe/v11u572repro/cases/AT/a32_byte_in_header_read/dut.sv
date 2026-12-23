// v11u572 § atomTypedLitElabAdjust572: attack case
module dut #(parameter byte P = 2'b11) (output byte o);
  assign o = P;
endmodule
