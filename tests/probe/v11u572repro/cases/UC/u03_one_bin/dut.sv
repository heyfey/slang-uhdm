// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  assign out = $unsigned({3'b101});
endmodule
