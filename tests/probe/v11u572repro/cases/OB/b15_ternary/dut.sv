// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (input logic a, output logic [3:0] o);
  parameter P = 1'b1;
  assign o = P ? 4'h1 : 4'h2;
endmodule
