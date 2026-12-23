// v11u572 § untypedOneBitLitNoSetRange572: attack case
package pk;
  parameter P = 1'b1;
endpackage
module dut (output int o);
  assign o = pk::P;
endmodule
