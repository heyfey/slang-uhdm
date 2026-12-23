// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o);
  parameter P = 1'bx;
  assign o = P;
endmodule
