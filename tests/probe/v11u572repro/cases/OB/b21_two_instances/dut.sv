// v11u572 § untypedOneBitLitNoSetRange572: attack case
module child (output int o);
  parameter P = 1'b1;
  assign o = P;
endmodule
module dut (output int o1, o2);
  child u1 (.o(o1));
  child #(.P(1'b0)) u2 (.o(o2));
endmodule
