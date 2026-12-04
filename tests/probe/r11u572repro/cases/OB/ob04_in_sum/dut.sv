// § untypedOneBitLitNoSetRange572: read inside an addition (ParamUnsignedLiteralSignext o8)
module dut (output int o);
  parameter P = 1'b1;
  assign o = 1 + P;
endmodule
