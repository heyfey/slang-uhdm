// v11u572 § atomTypedLitElabAdjust572: attack case
module child (output logic o);
  parameter shortint P = 4'h1;
  assign o = 1'b0;
endmodule
module dut (output logic o);
  child u (.o(o));
  defparam u.P = 4'h9;
endmodule
