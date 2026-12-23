// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o1, output logic o2);
  parameter P = 1'b1;
  assign o1 = P;
  assign o2 = P;
endmodule
