// v11u572 § atomTypedLitElabAdjust572: attack case
module child #(parameter byte P = 2'b10) (output logic o);
  assign o = 1'b0;
endmodule
module dut #(parameter byte Q = 2'b01) (output logic o);
  child #(.P(Q)) u (.o(o));
endmodule
