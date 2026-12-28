`define INCEPTION(xyz) \
  `define DEEPER (xyz)
module top(output logic [3:0] arm);
`define DEEPER (7)
  assign arm = `DEEPER;
endmodule
