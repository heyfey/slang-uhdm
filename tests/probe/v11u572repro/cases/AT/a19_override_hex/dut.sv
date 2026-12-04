// v11u572 § atomTypedLitElabAdjust572: attack case
module child #(parameter shortint P = 4'h1) (output logic o);
  assign o = 1'b0;
endmodule
module dut (output logic o);
  child #(.P(4'h7)) u (.o(o));
endmodule
