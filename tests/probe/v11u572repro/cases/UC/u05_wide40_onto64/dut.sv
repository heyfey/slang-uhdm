// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [63:0] out);
  assign out = $unsigned({8'hff, 32'h12345678});
endmodule
