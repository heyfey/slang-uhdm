`define MK(xyz) \
  `define DEEPER (xyz)
module top(output logic [7:0] arm);
`MK(8'hA5 ^ 8'h0F)
  assign arm = `DEEPER;
endmodule
