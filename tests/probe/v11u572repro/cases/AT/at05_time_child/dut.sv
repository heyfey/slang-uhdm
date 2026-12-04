// v11u572 § atomTypedLitElabAdjust572: attack case
module child #(parameter time P = 8'h10) (output logic o);
  assign o = 1'b0;
endmodule
module dut (output logic o);
  child u (.o(o));
endmodule
