// § untypedOneBitLitNoSetRange572: the range [0:0] with a wider literal
module dut (output int o);
  parameter [0:0] P = 4'b0001;
  assign o = P;
endmodule
