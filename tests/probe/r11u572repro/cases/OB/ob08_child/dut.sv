// § untypedOneBitLitNoSetRange572: in an instantiated child
module child (output int o);
  parameter P = 1'b1;
  assign o = P;
endmodule
module dut (output int o);
  child u (.o(o));
endmodule
