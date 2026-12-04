// § unsignedConcatArgKept572: the ComplexExprSize shape
module dut (out);
  output wire [31:0] out;
  assign out = $unsigned({(~^$unsigned((~&(8'ha4))))});
endmodule
