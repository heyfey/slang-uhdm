// § unsignedConcatArgKept572: a reduction operand
module dut (out);
  output wire [31:0] out;
  assign out = $unsigned({~^(8'ha4)});
endmodule
