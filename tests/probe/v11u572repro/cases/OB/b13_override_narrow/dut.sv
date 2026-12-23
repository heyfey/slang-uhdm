// v11u572 § untypedOneBitLitNoSetRange572: attack case
module child (output int o);
  parameter P = 4'hF;
  assign o = P;
endmodule
module dut (output int o);
  child #(.P(1'b0)) u (.o(o));
endmodule
