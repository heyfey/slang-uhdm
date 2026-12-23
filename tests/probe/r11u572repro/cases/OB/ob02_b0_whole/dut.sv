// § untypedOneBitLitNoSetRange572: `1'b0`
module dut (output logic [3:0] o);
  localparam P = 1'b0;
  assign o = P;
endmodule
