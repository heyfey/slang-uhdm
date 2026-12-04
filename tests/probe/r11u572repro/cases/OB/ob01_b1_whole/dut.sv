// § untypedOneBitLitNoSetRange572: an untyped parameter with a one-bit literal, read whole
module dut (output int o);
  parameter P = 1'b1;
  assign o = P;
endmodule
