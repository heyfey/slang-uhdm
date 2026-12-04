// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  wire [31:0] w = $unsigned({8'ha4});
  assign out = w;
endmodule
