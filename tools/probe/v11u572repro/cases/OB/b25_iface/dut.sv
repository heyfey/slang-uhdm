// v11u572 § untypedOneBitLitNoSetRange572: attack case
interface ifc (output int o);
  parameter P = 1'b1;
  assign o = P;
endinterface
module dut (output int o);
  ifc i(.o(o));
endmodule
