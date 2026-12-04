// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [127:0] out);
  assign out = $unsigned({1'b1, 64'h0});
endmodule
