// v11u572 § untypedOneBitLitNoSetRange572: attack case
module child (output int o);
  parameter P = 1'b1;
  assign o = P;
endmodule
module dut (output int o);
  child u (.o(o));
  defparam u.P = 1'b0;
endmodule
