// § unsignedConcatArgKept572: a concat as wide as the Lhs
module dut (out);
  output wire [7:0] out;
  assign out = $unsigned({8'ha4});
endmodule
