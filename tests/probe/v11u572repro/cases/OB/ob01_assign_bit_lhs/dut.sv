// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output logic o);
  parameter P = 1'b1;
  assign o = P;
endmodule
