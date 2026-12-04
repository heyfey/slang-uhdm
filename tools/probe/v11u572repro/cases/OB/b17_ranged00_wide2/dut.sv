// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o);
  parameter [0:0] P = 2'b01;
  assign o = P;
endmodule
