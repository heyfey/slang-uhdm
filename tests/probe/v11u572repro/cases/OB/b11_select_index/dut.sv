// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (input logic [1:0] a, output logic o);
  parameter P = 1'b1;
  assign o = a[P];
endmodule
