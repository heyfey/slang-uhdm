// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (input logic a, output logic o);
  parameter P = 1'b1;
  always_comb if (P) o = a; else o = 1'b0;
endmodule
