// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [15:0] a, output logic [15:0] b);
  assign {a, b} = $unsigned({4'h5, 4'h3});
endmodule
