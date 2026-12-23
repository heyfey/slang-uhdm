// § unsignedConcatArgKept572: binary operands
module dut (out);
  output wire [31:0] out;
  assign out = $unsigned({1'b1, 3'b101});
endmodule
