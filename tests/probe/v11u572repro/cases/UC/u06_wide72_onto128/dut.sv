// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [127:0] out);
  assign out = $unsigned({8'hff, 64'h1234567890abcdef});
endmodule
