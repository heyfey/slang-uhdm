// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o1, o2);
  parameter P = 1'b1;
  parameter Q = 1'b0;
  assign o1 = P;
  assign o2 = Q;
endmodule
