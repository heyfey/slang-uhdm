// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut #(parameter P = 1'b0) (output logic [7:0] o);
  assign o = P;
endmodule
