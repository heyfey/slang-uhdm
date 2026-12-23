// v11u572 § atomTypedLitElabAdjust572: attack case
module child (output logic o);
  parameter byte P = 2'b10;
  parameter byte Q = 2'b01;
  assign o = 1'b0;
endmodule
module dut (output logic o);
  child u (.o(o));
  defparam u.P = 3'b111, u.Q = 3'b110;
endmodule
