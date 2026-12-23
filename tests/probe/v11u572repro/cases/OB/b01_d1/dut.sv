// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o);
  parameter P = 1'd1;
  assign o = P;
endmodule
