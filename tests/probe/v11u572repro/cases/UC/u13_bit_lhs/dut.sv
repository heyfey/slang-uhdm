// v11u572 § unsignedConcatArgKept572: attack case
module dut (output bit [15:0] out);
  assign out = $unsigned({4'h5, 4'h3});
endmodule
