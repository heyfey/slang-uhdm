// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o);
  parameter P = 2'b01;
  assign o = P;
endmodule
