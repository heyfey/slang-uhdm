// v11u572 § untypedOneBitLitNoSetRange572: attack case
module child #(parameter P = 1'b1) (output int o);
  assign o = P;
endmodule
module dut (output int o);
  child #(.P(1'b0)) u (.o(o));
endmodule
