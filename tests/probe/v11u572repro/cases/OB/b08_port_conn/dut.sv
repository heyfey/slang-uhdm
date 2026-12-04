// v11u572 § untypedOneBitLitNoSetRange572: attack case
module child (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (output logic [3:0] o);
  parameter P = 1'b1;
  child u (.i(P), .o(o));
endmodule
