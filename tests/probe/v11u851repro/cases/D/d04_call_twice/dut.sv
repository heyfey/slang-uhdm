`define MK(xyz) \
  `define DEEPER (xyz)
module top(output logic [3:0] arm, output logic [3:0] arm2);
`MK(7)
  assign arm = `DEEPER;
`MK(3)
  assign arm2 = `DEEPER;
endmodule
