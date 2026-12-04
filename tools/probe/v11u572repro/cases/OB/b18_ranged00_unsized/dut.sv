// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o);
  parameter [0:0] P = 1;
  assign o = P;
endmodule
