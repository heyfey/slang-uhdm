// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  assign out[15:0] = $unsigned({4'h5, 4'h3});
  assign out[31:16] = '0;
endmodule
