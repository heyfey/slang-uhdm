// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  assign out = $unsigned({4'd5, 4'd3});
endmodule
