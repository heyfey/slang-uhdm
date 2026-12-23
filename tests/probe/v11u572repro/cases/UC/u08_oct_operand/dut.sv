// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  assign out = $unsigned({6'o17, 2'b01});
endmodule
