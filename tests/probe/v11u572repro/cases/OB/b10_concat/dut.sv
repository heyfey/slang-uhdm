// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (input logic [2:0] a, output logic [3:0] o);
  parameter P = 1'b1;
  assign o = {P, a};
endmodule
