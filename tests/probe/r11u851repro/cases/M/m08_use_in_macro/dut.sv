`define INCEPTION(xyz) \
  `define DEEPER (xyz)
`define USE `DEEPER
module top(output logic [3:0] arm);
`INCEPTION(7)
  assign arm = `USE;
endmodule
