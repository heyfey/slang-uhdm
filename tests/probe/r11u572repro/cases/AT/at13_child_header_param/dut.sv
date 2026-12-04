// § atomTypedLitElabAdjust572: a header parameter of an instantiated child, not overridden
module child #(parameter shortint P = 2'b10) (output logic o);
  assign o = 1'b0;
endmodule
module dut (output logic o);
  child u (.o(o));
endmodule
