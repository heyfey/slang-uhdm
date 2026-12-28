`define MK(xyz) \
  `define DEEPER (xyz)
`define DEEPER 2
`undef DEEPER
module top(output logic [3:0] arm);
`MK(5)
  assign arm = `DEEPER;
endmodule
