// v11u572 § unsignedConcatArgKept572: attack case
module dut (output integer out);
  assign out = $unsigned({8'ha4});
endmodule
