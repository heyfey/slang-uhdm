// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o);
  parameter [1:0] P = 1'b1;
  assign o = P;
endmodule
