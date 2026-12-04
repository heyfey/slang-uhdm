// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [127:0] out);
  assign out = $unsigned({32'h12345678, 32'h9abcdef0});
endmodule
