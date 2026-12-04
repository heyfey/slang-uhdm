// § untypedOneBitLitNoSetRange572: a ranged untyped parameter with the range [0:0]
module dut (output int o);
  parameter [0:0] P = 1'b1;
  assign o = P;
endmodule
