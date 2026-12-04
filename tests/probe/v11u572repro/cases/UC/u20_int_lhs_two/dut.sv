// v11u572 § unsignedConcatArgKept572: attack case
module dut (output int out);
  assign out = $unsigned({1'b1, 1'b0, 2'b11});
endmodule
