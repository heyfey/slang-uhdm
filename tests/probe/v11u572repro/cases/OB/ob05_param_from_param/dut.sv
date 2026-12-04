// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o);
  parameter A = 1'b1;
  parameter P = A;
  assign o = P;
endmodule
