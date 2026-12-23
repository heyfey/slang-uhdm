module sub(output logic [63:0] c);
  assign c = {1, 2};
endmodule
module dut(output logic [63:0] c, output logic [63:0] d);
  sub u1(.c);
  sub u2(.c(d));
endmodule
