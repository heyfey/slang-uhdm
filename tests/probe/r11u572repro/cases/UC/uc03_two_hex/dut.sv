// § unsignedConcatArgKept572: two operands
module dut (output logic [31:0] out);
  assign out = $unsigned({4'h5, 4'h3});
endmodule
