// v11u572 § atomTypedLitElabAdjust572: attack case
module child #(parameter byte P = 2'b10) (output logic o);
  assign o = P[0];
endmodule
module dut (output logic o1, o2);
  child u1 (.o(o1));
  child #(.P(8'h01)) u2 (.o(o2));
endmodule
