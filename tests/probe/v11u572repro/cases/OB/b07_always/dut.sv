// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output logic [3:0] o);
  parameter P = 1'b1;
  always_comb o = P;
endmodule
