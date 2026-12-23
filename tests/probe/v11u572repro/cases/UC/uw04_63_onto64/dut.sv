// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [63:0] out);
  assign out = $unsigned({31'h1, 32'h2});
endmodule
