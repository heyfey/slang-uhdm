// v11u572 § atomTypedLitElabAdjust572: attack case
module child (output logic o);
  parameter byte P = 2'b10;
  assign o = 1'b0;
endmodule
module dut (output logic o1, o2);
  child u1 (.o(o1));
  child u2 (.o(o2));
  defparam u1.P = 3'b111;
endmodule
